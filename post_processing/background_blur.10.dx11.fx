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
void fxo_entry2(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID, uint3 dispatchThreadID : SV_DispatchThreadID, uniform int BlurIntensity)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;
    uint4 r8 = 0u;
    uint4 r9 = 0u;
    uint4 r10 = 0u;

    r0.xy = (uint4(groupID, 0u).xyxx << (uint4(3u, 3u, 0u, 0u) & 31u)).xy;
    r0.xy = (asint((r0.xyxx + uint4(4294967292u, 4294967292u, 0u, 0u)))).xy;
    r0.zw = (uint4(groupThreadID, 0u).xxxy << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
    int4 fxo_tmp_expr_s1 = asint((r0.xyxx + r0.zwzz));
    uint4 fxo_tmp_ssa_s2 = ((uint4)(asuint(max(asint(uint4(fxo_tmp_expr_s1.x, fxo_tmp_expr_s1.y, fxo_tmp_expr_s1.x, fxo_tmp_expr_s1.x)), asint(uint4(0u, 0u, 0u, 0u))))));
    uint4 fxo_tmp_ssa_s3 = (asint((asuint(float4(asfloat(g_inputSizeX), asfloat(g_inputSizeY), asfloat(g_outputSizeX), asfloat(g_outputSizeY)).xyxx) + uint4(4294967295u, 4294967295u, 0u, 0u))));
    uint4 fxo_tmp_ssa_s4 = ((uint4)(asuint(min(asint(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x)), asint(uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x))))));
    uint4 fxo_tmp_ssa_s5 = ((uint4(groupThreadID, 0u).yyyy * (16u).xxxx) + uint4(r0.z, r0.z, r0.z, r0.z));
    r0.xy = fxo_tmp_ssa_s2.xy;
    r0.z = asuint(fxo_tmp_ssa_s5).z;
    r1.xy = fxo_tmp_ssa_s3.xy;
    r2.xy = fxo_tmp_ssa_s4.xy;
    r3.xyzw = (asint((r2.xyxy + uint4(1u, 0u, 0u, 1u)))).xyzw;
    uint4 fxo_tmp_ssa_s6 = ((uint4)(asuint(max(asint(r3), asint(uint4(0u, 0u, 0u, 0u))))));
    uint4 fxo_tmp_ssa_s7 = ((uint4)(asuint(min(asint(r1.xyxy), asint(fxo_tmp_ssa_s6.zwxy)))));
    uint4 fxo_ssa_145_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_153_0 = asuint((g_inputBuf.Load(asint(uint4(fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s7.w, fxo_ssa_145_0.z, fxo_ssa_145_0.w)).xyz).xywz));
    uint4 fxo_ssa_162_0 = asuint((asfloat(uint4(f32tof16(asfloat(uint4(fxo_ssa_153_0.x, fxo_ssa_153_0.y, fxo_ssa_153_0.x, fxo_ssa_153_0.w)).x), f32tof16(asfloat(uint4(fxo_ssa_153_0.x, fxo_ssa_153_0.y, fxo_ssa_153_0.x, fxo_ssa_153_0.w)).y), f32tof16(asfloat(uint4(fxo_ssa_153_0.x, fxo_ssa_153_0.y, fxo_ssa_153_0.x, fxo_ssa_153_0.w)).z), f32tof16(asfloat(uint4(fxo_ssa_153_0.x, fxo_ssa_153_0.y, fxo_ssa_153_0.x, fxo_ssa_153_0.w)).w)))));
    uint4 fxo_ssa_167_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_175_0 = asuint((g_inputBuf.Load(asint(uint4(r2.x, r2.y, fxo_ssa_167_0.z, fxo_ssa_167_0.w)).xyz).xyzw));
    r0.xy = fxo_ssa_162_0.xy;
    r0.w = fxo_ssa_162_0.w;
    r2.zw = fxo_ssa_167_0.zw;
    r3.xyzw = fxo_tmp_ssa_s7.xyzw;
    r4.xyz = fxo_ssa_175_0.xyz;
    r4.w = fxo_ssa_145_0.w;
    r1.zw = (asint((r2.xxxy + uint4(0u, 0u, 1u, 1u)))).zw;
    uint4 fxo_tmp_ssa_s12 = ((uint4)(asuint(max(asint(r1.zzzw), asint(uint4(0u, 0u, 0u, 0u))))));
    uint4 fxo_tmp_ssa_s13 = ((uint4)(asuint(min(asint(uint4(r1.x, r1.y, r1.x, r1.x)), asint(uint4(fxo_tmp_ssa_s12.z, fxo_tmp_ssa_s12.w, fxo_tmp_ssa_s12.z, fxo_tmp_ssa_s12.z))))));
    uint4 fxo_tmp_ssa_s14 = asuint((asfloat(uint4(f32tof16(asfloat(r4.xyzx).x), f32tof16(asfloat(r4.xyzx).y), f32tof16(asfloat(r4.xyzx).z), f32tof16(asfloat(r4.xyzx).w)))));
    if (BlurIntensity == 0) {
        fxo_shared_0_0[asuint(uint4(((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x)).x].words[(0u >> 2u) + 0u] = asuint(uint4(((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).x, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).x, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).x, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).x)).x;
        fxo_shared_0_1[asuint(uint4(((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x)).x].words[(0u >> 2u) + 0u] = asuint(uint4(((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).y, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).y, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).y, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).y)).x;
        fxo_shared_0_2[asuint(uint4(((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x)).x].words[(0u >> 2u) + 0u] = asuint(uint4(((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).w, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).w, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).w, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).w)).x;
    }
    else if (BlurIntensity == 1) {
        fxo_shared_1_0[asuint(uint4(((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x)).x].words[(0u >> 2u) + 0u] = asuint(uint4(((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).x, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).x, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).x, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).x)).x;
        fxo_shared_1_1[asuint(uint4(((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x)).x].words[(0u >> 2u) + 0u] = asuint(uint4(((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).y, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).y, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).y, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).y)).x;
        fxo_shared_1_2[asuint(uint4(((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x)).x].words[(0u >> 2u) + 0u] = asuint(uint4(((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).w, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).w, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).w, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).w)).x;
    }
    else if (BlurIntensity == 2) {
        fxo_shared_2_0[asuint(uint4(((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x)).x].words[(0u >> 2u) + 0u] = asuint(uint4(((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).x, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).x, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).x, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).x)).x;
        fxo_shared_2_1[asuint(uint4(((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x)).x].words[(0u >> 2u) + 0u] = asuint(uint4(((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).y, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).y, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).y, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).y)).x;
        fxo_shared_2_2[asuint(uint4(((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x)).x].words[(0u >> 2u) + 0u] = asuint(uint4(((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).w, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).w, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).w, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).w)).x;
    }
    else if (BlurIntensity == 3) {
        fxo_shared_3_0[asuint(uint4(((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x)).x].words[(0u >> 2u) + 0u] = asuint(uint4(((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).x, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).x, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).x, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).x)).x;
        fxo_shared_3_1[asuint(uint4(((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x)).x].words[(0u >> 2u) + 0u] = asuint(uint4(((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).y, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).y, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).y, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).y)).x;
        fxo_shared_3_2[asuint(uint4(((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x)).x].words[(0u >> 2u) + 0u] = asuint(uint4(((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).w, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).w, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).w, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).w)).x;
    }
    else {
        fxo_shared_4_0[asuint(uint4(((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x)).x].words[(0u >> 2u) + 0u] = asuint(uint4(((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).x, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).x, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).x, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).x)).x;
        fxo_shared_4_1[asuint(uint4(((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x)).x].words[(0u >> 2u) + 0u] = asuint(uint4(((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).y, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).y, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).y, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).y)).x;
        fxo_shared_4_2[asuint(uint4(((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x, ((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx).x)).x].words[(0u >> 2u) + 0u] = asuint(uint4(((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).w, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).w, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).w, ((r0.xyxw * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.z)).w)).x;
    }
    uint4 fxo_ssa_265_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_273_0 = asuint((g_inputBuf.Load(asint(uint4(r3.x, r3.y, fxo_ssa_265_0.z, fxo_ssa_265_0.w)).xyz).xywz));
    uint4 fxo_ssa_282_0 = asuint((asfloat(uint4(f32tof16(asfloat(uint4(fxo_ssa_273_0.x, fxo_ssa_273_0.y, fxo_ssa_273_0.x, fxo_ssa_273_0.w)).x), f32tof16(asfloat(uint4(fxo_ssa_273_0.x, fxo_ssa_273_0.y, fxo_ssa_273_0.x, fxo_ssa_273_0.w)).y), f32tof16(asfloat(uint4(fxo_ssa_273_0.x, fxo_ssa_273_0.y, fxo_ssa_273_0.x, fxo_ssa_273_0.w)).z), f32tof16(asfloat(uint4(fxo_ssa_273_0.x, fxo_ssa_273_0.y, fxo_ssa_273_0.x, fxo_ssa_273_0.w)).w)))));
    uint4 fxo_ssa_287_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_295_0 = asuint((g_inputBuf.Load(asint(uint4(fxo_tmp_ssa_s13.x, fxo_tmp_ssa_s13.y, fxo_ssa_287_0.z, fxo_ssa_287_0.w)).xyz).xyzw));
    uint4 fxo_ssa_304_0 = asuint((asfloat(uint4(f32tof16(asfloat(uint4(fxo_ssa_295_0.x, fxo_ssa_295_0.y, fxo_ssa_295_0.z, fxo_ssa_295_0.x)).x), f32tof16(asfloat(uint4(fxo_ssa_295_0.x, fxo_ssa_295_0.y, fxo_ssa_295_0.z, fxo_ssa_295_0.x)).y), f32tof16(asfloat(uint4(fxo_ssa_295_0.x, fxo_ssa_295_0.y, fxo_ssa_295_0.z, fxo_ssa_295_0.x)).z), f32tof16(asfloat(uint4(fxo_ssa_295_0.x, fxo_ssa_295_0.y, fxo_ssa_295_0.z, fxo_ssa_295_0.x)).w)))));
    r0.xy = asuint(((uint4(fxo_ssa_304_0.x, fxo_ssa_304_0.y, fxo_ssa_304_0.x, fxo_ssa_304_0.z) * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_ssa_282_0.x, fxo_ssa_282_0.y, fxo_ssa_282_0.x, fxo_ssa_282_0.w))).xy;
    r0.w = asuint(((uint4(fxo_ssa_304_0.x, fxo_ssa_304_0.y, fxo_ssa_304_0.x, fxo_ssa_304_0.z) * uint4(65536u, 65536u, 0u, 65536u)) + uint4(fxo_ssa_282_0.x, fxo_ssa_282_0.y, fxo_ssa_282_0.x, fxo_ssa_282_0.w))).w;
    r1.xyz = fxo_ssa_304_0.xyz;
    r1.w = fxo_ssa_287_0.w;
    r2.xy = asuint(((uint4(groupThreadID, 0u).yyyy * uint4(16u, 8u, 0u, 0u)) + uint4(groupThreadID, 0u).xxxx)).xy;
    r2.z = fxo_tmp_ssa_s14.z;
    r3.zw = fxo_ssa_265_0.zw;
    r1.x = (asint((r2.xxxx + (8u).xxxx))).x;
    if (BlurIntensity == 0) {
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r0.xxxx).x;
        fxo_shared_0_1[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r0.yyyy).x;
        fxo_shared_0_2[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r0.wwww).x;
    }
    else if (BlurIntensity == 1) {
        fxo_shared_1_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r0.xxxx).x;
        fxo_shared_1_1[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r0.yyyy).x;
        fxo_shared_1_2[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r0.wwww).x;
    }
    else if (BlurIntensity == 2) {
        fxo_shared_2_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r0.xxxx).x;
        fxo_shared_2_1[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r0.yyyy).x;
        fxo_shared_2_2[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r0.wwww).x;
    }
    else if (BlurIntensity == 3) {
        fxo_shared_3_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r0.xxxx).x;
        fxo_shared_3_1[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r0.yyyy).x;
        fxo_shared_3_2[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r0.wwww).x;
    }
    else {
        fxo_shared_4_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r0.xxxx).x;
        fxo_shared_4_1[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r0.yyyy).x;
        fxo_shared_4_2[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r0.wwww).x;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.x = ((uint4(groupThreadID, 0u).xxxx & (4u).xxxx)).x;
    if (BlurIntensity == 0) {
        uint4 fxo_tmp_ssa_s19 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s20 = asuint((asfloat(uint4(fxo_shared_0_1[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s21 = asuint((asfloat(uint4(fxo_shared_0_2[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s22 = asint((r0.xxxx + r2.xxxx));
        r0.x = asuint(fxo_tmp_ssa_s22).x;
        r0.y = fxo_tmp_ssa_s19.y;
        r0.w = fxo_tmp_ssa_s20.w;
        r1.x = fxo_tmp_ssa_s21.x;
    }
    else if (BlurIntensity == 1) {
        uint4 fxo_tmp_ssa_s132 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s133 = asuint((asfloat(uint4(fxo_shared_1_1[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s134 = asuint((asfloat(uint4(fxo_shared_1_2[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s22 = asint((r0.xxxx + r2.xxxx));
        r0.x = asuint(fxo_tmp_ssa_s22).x;
        r0.y = fxo_tmp_ssa_s132.y;
        r0.w = fxo_tmp_ssa_s133.w;
        r1.x = fxo_tmp_ssa_s134.x;
    }
    else if (BlurIntensity == 2) {
        uint4 fxo_tmp_ssa_s217 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s218 = asuint((asfloat(uint4(fxo_shared_2_1[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s219 = asuint((asfloat(uint4(fxo_shared_2_2[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s22 = asint((r0.xxxx + r2.xxxx));
        r0.x = asuint(fxo_tmp_ssa_s22).x;
        r0.y = fxo_tmp_ssa_s217.y;
        r0.w = fxo_tmp_ssa_s218.w;
        r1.x = fxo_tmp_ssa_s219.x;
    }
    else if (BlurIntensity == 3) {
        uint4 fxo_tmp_ssa_s302 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s303 = asuint((asfloat(uint4(fxo_shared_3_1[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s304 = asuint((asfloat(uint4(fxo_shared_3_2[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s22 = asint((r0.xxxx + r2.xxxx));
        r0.x = asuint(fxo_tmp_ssa_s22).x;
        r0.y = fxo_tmp_ssa_s302.y;
        r0.w = fxo_tmp_ssa_s303.w;
        r1.x = fxo_tmp_ssa_s304.x;
    }
    else {
        uint4 fxo_tmp_ssa_s379 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s380 = asuint((asfloat(uint4(fxo_shared_4_1[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s381 = asuint((asfloat(uint4(fxo_shared_4_2[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(uint4(asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x, asint((r0.xxxx + r2.xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s22 = asint((r0.xxxx + r2.xxxx));
        r0.x = asuint(fxo_tmp_ssa_s22).x;
        r0.y = fxo_tmp_ssa_s379.y;
        r0.w = fxo_tmp_ssa_s380.w;
        r1.x = fxo_tmp_ssa_s381.x;
    }
    r3.xyzw = (asint((r0.xxxx + uint4(1u, 2u, 3u, 4u)))).xyzw;
    if (BlurIntensity == 0) {
        uint4 fxo_tmp_ssa_s23 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s24 = asuint((asfloat(uint4(fxo_shared_0_1[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s25 = asuint((asfloat(uint4(fxo_shared_0_2[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s26 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s27 = asuint((asfloat(uint4(fxo_shared_0_1[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s28 = asuint((asfloat(uint4(fxo_shared_0_2[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s29 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s30 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s31 = asuint((asfloat(uint4(fxo_shared_0_1[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s32 = asuint((asfloat(uint4(fxo_shared_0_1[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s33 = asuint((asfloat(uint4(fxo_shared_0_2[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s34 = asuint((asfloat(uint4(fxo_shared_0_2[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s35 = asuint((float4(f16tof32(asuint(uint4(fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w)).x), f16tof32(asuint(uint4(fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w)).y), f16tof32(asuint(uint4(fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w)).z), f16tof32(asuint(uint4(fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w)).w))));
        r0.x = fxo_tmp_ssa_s23.x;
        r1.y = fxo_tmp_ssa_s24.y;
        r1.z = fxo_tmp_ssa_s25.z;
        r1.w = fxo_tmp_ssa_s26.w;
        r2.x = fxo_tmp_ssa_s27.x;
        r2.z = fxo_tmp_ssa_s28.z;
        r2.w = fxo_tmp_ssa_s29.w;
        r3.x = fxo_tmp_ssa_s30.x;
        r3.y = fxo_tmp_ssa_s31.y;
        r3.z = fxo_tmp_ssa_s33.z;
        r3.w = fxo_tmp_ssa_s34.w;
        r4.x = fxo_tmp_ssa_s32.x;
        r5.x = fxo_tmp_ssa_s35.x;
    }
    else if (BlurIntensity == 1) {
        uint4 fxo_tmp_ssa_s135 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s136 = asuint((asfloat(uint4(fxo_shared_1_1[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s137 = asuint((asfloat(uint4(fxo_shared_1_2[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s138 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s139 = asuint((asfloat(uint4(fxo_shared_1_1[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s140 = asuint((asfloat(uint4(fxo_shared_1_2[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s141 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s142 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s143 = asuint((asfloat(uint4(fxo_shared_1_1[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s144 = asuint((asfloat(uint4(fxo_shared_1_1[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s145 = asuint((asfloat(uint4(fxo_shared_1_2[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s146 = asuint((asfloat(uint4(fxo_shared_1_2[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s147 = asuint((float4(f16tof32(asuint(uint4(fxo_tmp_ssa_s138.w, fxo_tmp_ssa_s138.w, fxo_tmp_ssa_s138.w, fxo_tmp_ssa_s138.w)).x), f16tof32(asuint(uint4(fxo_tmp_ssa_s138.w, fxo_tmp_ssa_s138.w, fxo_tmp_ssa_s138.w, fxo_tmp_ssa_s138.w)).y), f16tof32(asuint(uint4(fxo_tmp_ssa_s138.w, fxo_tmp_ssa_s138.w, fxo_tmp_ssa_s138.w, fxo_tmp_ssa_s138.w)).z), f16tof32(asuint(uint4(fxo_tmp_ssa_s138.w, fxo_tmp_ssa_s138.w, fxo_tmp_ssa_s138.w, fxo_tmp_ssa_s138.w)).w))));
        r0.x = fxo_tmp_ssa_s135.x;
        r1.y = fxo_tmp_ssa_s136.y;
        r1.z = fxo_tmp_ssa_s137.z;
        r1.w = fxo_tmp_ssa_s138.w;
        r2.x = fxo_tmp_ssa_s139.x;
        r2.z = fxo_tmp_ssa_s140.z;
        r2.w = fxo_tmp_ssa_s141.w;
        r3.x = fxo_tmp_ssa_s142.x;
        r3.y = fxo_tmp_ssa_s143.y;
        r3.z = fxo_tmp_ssa_s145.z;
        r3.w = fxo_tmp_ssa_s146.w;
        r4.x = fxo_tmp_ssa_s144.x;
        r5.x = fxo_tmp_ssa_s147.x;
    }
    else if (BlurIntensity == 2) {
        uint4 fxo_tmp_ssa_s220 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s221 = asuint((asfloat(uint4(fxo_shared_2_1[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s222 = asuint((asfloat(uint4(fxo_shared_2_2[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s223 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s224 = asuint((asfloat(uint4(fxo_shared_2_1[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s225 = asuint((asfloat(uint4(fxo_shared_2_2[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s226 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s227 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s228 = asuint((asfloat(uint4(fxo_shared_2_1[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s229 = asuint((asfloat(uint4(fxo_shared_2_1[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s230 = asuint((asfloat(uint4(fxo_shared_2_2[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s231 = asuint((asfloat(uint4(fxo_shared_2_2[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s232 = asuint((float4(f16tof32(asuint(uint4(fxo_tmp_ssa_s223.w, fxo_tmp_ssa_s223.w, fxo_tmp_ssa_s223.w, fxo_tmp_ssa_s223.w)).x), f16tof32(asuint(uint4(fxo_tmp_ssa_s223.w, fxo_tmp_ssa_s223.w, fxo_tmp_ssa_s223.w, fxo_tmp_ssa_s223.w)).y), f16tof32(asuint(uint4(fxo_tmp_ssa_s223.w, fxo_tmp_ssa_s223.w, fxo_tmp_ssa_s223.w, fxo_tmp_ssa_s223.w)).z), f16tof32(asuint(uint4(fxo_tmp_ssa_s223.w, fxo_tmp_ssa_s223.w, fxo_tmp_ssa_s223.w, fxo_tmp_ssa_s223.w)).w))));
        r0.x = fxo_tmp_ssa_s220.x;
        r1.y = fxo_tmp_ssa_s221.y;
        r1.z = fxo_tmp_ssa_s222.z;
        r1.w = fxo_tmp_ssa_s223.w;
        r2.x = fxo_tmp_ssa_s224.x;
        r2.z = fxo_tmp_ssa_s225.z;
        r2.w = fxo_tmp_ssa_s226.w;
        r3.x = fxo_tmp_ssa_s227.x;
        r3.y = fxo_tmp_ssa_s228.y;
        r3.z = fxo_tmp_ssa_s230.z;
        r3.w = fxo_tmp_ssa_s231.w;
        r4.x = fxo_tmp_ssa_s229.x;
        r5.x = fxo_tmp_ssa_s232.x;
    }
    else if (BlurIntensity == 3) {
        uint4 fxo_tmp_ssa_s305 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s306 = asuint((asfloat(uint4(fxo_shared_3_1[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s307 = asuint((asfloat(uint4(fxo_shared_3_2[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s308 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s309 = asuint((asfloat(uint4(fxo_shared_3_1[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s310 = asuint((asfloat(uint4(fxo_shared_3_2[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s311 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s312 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s313 = asuint((asfloat(uint4(fxo_shared_3_1[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s314 = asuint((asfloat(uint4(fxo_shared_3_1[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s315 = asuint((asfloat(uint4(fxo_shared_3_2[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s316 = asuint((asfloat(uint4(fxo_shared_3_2[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s317 = asuint((float4(f16tof32(asuint(uint4(fxo_tmp_ssa_s308.w, fxo_tmp_ssa_s308.w, fxo_tmp_ssa_s308.w, fxo_tmp_ssa_s308.w)).x), f16tof32(asuint(uint4(fxo_tmp_ssa_s308.w, fxo_tmp_ssa_s308.w, fxo_tmp_ssa_s308.w, fxo_tmp_ssa_s308.w)).y), f16tof32(asuint(uint4(fxo_tmp_ssa_s308.w, fxo_tmp_ssa_s308.w, fxo_tmp_ssa_s308.w, fxo_tmp_ssa_s308.w)).z), f16tof32(asuint(uint4(fxo_tmp_ssa_s308.w, fxo_tmp_ssa_s308.w, fxo_tmp_ssa_s308.w, fxo_tmp_ssa_s308.w)).w))));
        r0.x = fxo_tmp_ssa_s305.x;
        r1.y = fxo_tmp_ssa_s306.y;
        r1.z = fxo_tmp_ssa_s307.z;
        r1.w = fxo_tmp_ssa_s308.w;
        r2.x = fxo_tmp_ssa_s309.x;
        r2.z = fxo_tmp_ssa_s310.z;
        r2.w = fxo_tmp_ssa_s311.w;
        r3.x = fxo_tmp_ssa_s312.x;
        r3.y = fxo_tmp_ssa_s313.y;
        r3.z = fxo_tmp_ssa_s315.z;
        r3.w = fxo_tmp_ssa_s316.w;
        r4.x = fxo_tmp_ssa_s314.x;
        r5.x = fxo_tmp_ssa_s317.x;
    }
    else {
        uint4 fxo_tmp_ssa_s382 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s383 = asuint((asfloat(uint4(fxo_shared_4_1[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s384 = asuint((asfloat(uint4(fxo_shared_4_2[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s385 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s386 = asuint((asfloat(uint4(fxo_shared_4_1[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s387 = asuint((asfloat(uint4(fxo_shared_4_2[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s388 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s389 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s390 = asuint((asfloat(uint4(fxo_shared_4_1[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s391 = asuint((asfloat(uint4(fxo_shared_4_1[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s392 = asuint((asfloat(uint4(fxo_shared_4_2[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s393 = asuint((asfloat(uint4(fxo_shared_4_2[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s394 = asuint((float4(f16tof32(asuint(uint4(fxo_tmp_ssa_s385.w, fxo_tmp_ssa_s385.w, fxo_tmp_ssa_s385.w, fxo_tmp_ssa_s385.w)).x), f16tof32(asuint(uint4(fxo_tmp_ssa_s385.w, fxo_tmp_ssa_s385.w, fxo_tmp_ssa_s385.w, fxo_tmp_ssa_s385.w)).y), f16tof32(asuint(uint4(fxo_tmp_ssa_s385.w, fxo_tmp_ssa_s385.w, fxo_tmp_ssa_s385.w, fxo_tmp_ssa_s385.w)).z), f16tof32(asuint(uint4(fxo_tmp_ssa_s385.w, fxo_tmp_ssa_s385.w, fxo_tmp_ssa_s385.w, fxo_tmp_ssa_s385.w)).w))));
        r0.x = fxo_tmp_ssa_s382.x;
        r1.y = fxo_tmp_ssa_s383.y;
        r1.z = fxo_tmp_ssa_s384.z;
        r1.w = fxo_tmp_ssa_s385.w;
        r2.x = fxo_tmp_ssa_s386.x;
        r2.z = fxo_tmp_ssa_s387.z;
        r2.w = fxo_tmp_ssa_s388.w;
        r3.x = fxo_tmp_ssa_s389.x;
        r3.y = fxo_tmp_ssa_s390.y;
        r3.z = fxo_tmp_ssa_s392.z;
        r3.w = fxo_tmp_ssa_s393.w;
        r4.x = fxo_tmp_ssa_s391.x;
        r5.x = fxo_tmp_ssa_s394.x;
    }
    r1.w = (r1.wwww >> ((16u).xxxx & 31u)).w;
    uint4 fxo_ssa_526_0 = asuint((float4(f16tof32(asuint(r1.wwww).x), f16tof32(asuint(r1.wwww).y), f16tof32(asuint(r1.wwww).z), f16tof32(asuint(r1.wwww).w))));
    r6.x = fxo_ssa_526_0.x;
    r1.w = (r2.xxxx >> ((16u).xxxx & 31u)).w;
    uint4 fxo_ssa_538_0 = asuint((float4(f16tof32(asuint(r1.wwww).x), f16tof32(asuint(r1.wwww).y), f16tof32(asuint(r1.wwww).z), f16tof32(asuint(r1.wwww).w))));
    uint4 fxo_tmp_ssa_s37 = asuint((float4(f16tof32(asuint(r2.xxzx).x), f16tof32(asuint(r2.xxzx).y), f16tof32(asuint(r2.xxzx).z), f16tof32(asuint(r2.xxzx).w))));
    r5.yz = fxo_tmp_ssa_s37.yz;
    r6.y = fxo_ssa_538_0.y;
    r1.w = (r2.zzzz >> ((16u).xxxx & 31u)).w;
    uint4 fxo_ssa_555_0 = asuint((float4(f16tof32(asuint(r1.wwww).x), f16tof32(asuint(r1.wwww).y), f16tof32(asuint(r1.wwww).z), f16tof32(asuint(r1.wwww).w))));
    r6.z = fxo_ssa_555_0.z;
    r1.w = (r0.xxxx >> ((16u).xxxx & 31u)).w;
    uint4 fxo_ssa_567_0 = asuint((float4(f16tof32(asuint(r0.xxxx).x), f16tof32(asuint(r0.xxxx).y), f16tof32(asuint(r0.xxxx).z), f16tof32(asuint(r0.xxxx).w))));
    uint4 fxo_ssa_572_0 = asuint((float4(f16tof32(asuint(r1.wwww).x), f16tof32(asuint(r1.wwww).y), f16tof32(asuint(r1.wwww).z), f16tof32(asuint(r1.wwww).w))));
    r7.x = fxo_ssa_567_0.x;
    r8.x = fxo_ssa_572_0.x;
    r0.x = (r1.yyyy >> ((16u).xxxx & 31u)).x;
    uint4 fxo_ssa_584_0 = asuint((float4(f16tof32(asuint(r0.xxxx).x), f16tof32(asuint(r0.xxxx).y), f16tof32(asuint(r0.xxxx).z), f16tof32(asuint(r0.xxxx).w))));
    r8.y = fxo_ssa_584_0.y;
    r0.x = (r1.zzzz >> ((16u).xxxx & 31u)).x;
    uint4 fxo_tmp_ssa_s39 = asuint((float4(f16tof32(asuint(r1.yyzy).x), f16tof32(asuint(r1.yyzy).y), f16tof32(asuint(r1.yyzy).z), f16tof32(asuint(r1.yyzy).w))));
    uint4 fxo_ssa_601_0 = asuint((float4(f16tof32(asuint(r0.xxxx).x), f16tof32(asuint(r0.xxxx).y), f16tof32(asuint(r0.xxxx).z), f16tof32(asuint(r0.xxxx).w))));
    precise float4 fxo_precise_606 = (asfloat(r6.xxyz) + asfloat(uint4(r8.x, r8.x, r8.y, fxo_ssa_601_0.z)));
    uint4 fxo_ssa_606_0 = asuint((fxo_precise_606));
    precise float4 fxo_precise_613 = (asfloat(uint4(asuint(fxo_ssa_606_0).y, asuint(fxo_ssa_606_0).y, asuint(fxo_ssa_606_0).z, asuint(fxo_ssa_606_0).w)) * float4(0.0f, ((BlurIntensity == 0) ? (0.21875f) : (BlurIntensity == 1) ? (0.1796875f) : (BlurIntensity == 2) ? (0.15f) : (BlurIntensity == 3) ? (0.2f) : (0.1f)), ((BlurIntensity == 0) ? (0.21875f) : (BlurIntensity == 1) ? (0.1796875f) : (BlurIntensity == 2) ? (0.15f) : (BlurIntensity == 3) ? (0.2f) : (0.1f)), ((BlurIntensity == 0) ? (0.21875f) : (BlurIntensity == 1) ? (0.1796875f) : (BlurIntensity == 2) ? (0.15f) : (BlurIntensity == 3) ? (0.2f) : (0.1f))));
    uint4 fxo_ssa_613_0 = asuint((fxo_precise_613));
    precise float4 fxo_precise_623 = mad(asfloat(r5.xxyz), float4(0.0f, ((BlurIntensity == 0) ? (0.2734375f) : (BlurIntensity == 1) ? (0.1953125f) : (BlurIntensity == 2) ? (0.3f) : (BlurIntensity == 3) ? (0.25f) : (0.2f)), ((BlurIntensity == 0) ? (0.2734375f) : (BlurIntensity == 1) ? (0.1953125f) : (BlurIntensity == 2) ? (0.3f) : (BlurIntensity == 3) ? (0.25f) : (0.2f)), ((BlurIntensity == 0) ? (0.2734375f) : (BlurIntensity == 1) ? (0.1953125f) : (BlurIntensity == 2) ? (0.3f) : (BlurIntensity == 3) ? (0.25f) : (0.2f))), asfloat(uint4(asuint(fxo_ssa_613_0).y, asuint(fxo_ssa_613_0).y, asuint(fxo_ssa_613_0).z, asuint(fxo_ssa_613_0).w)));
    uint4 fxo_ssa_623_0 = asuint((fxo_precise_623));
    uint4 fxo_tmp_ssa_s46 = asuint((float4(f16tof32(asuint(r2.wwww).x), f16tof32(asuint(r2.wwww).y), f16tof32(asuint(r2.wwww).z), f16tof32(asuint(r2.wwww).w))));
    r1.yzw = asuint(fxo_ssa_623_0).yzw;
    r7.yz = fxo_tmp_ssa_s39.yz;
    r8.z = fxo_ssa_601_0.z;
    r9.x = fxo_tmp_ssa_s46.x;
    r0.x = (r2.wwww >> ((16u).xxxx & 31u)).x;
    uint4 fxo_ssa_647_0 = asuint((float4(f16tof32(asuint(r0.xxxx).x), f16tof32(asuint(r0.xxxx).y), f16tof32(asuint(r0.xxxx).z), f16tof32(asuint(r0.xxxx).w))));
    r10.x = fxo_ssa_647_0.x;
    r0.x = (r3.yyyy >> ((16u).xxxx & 31u)).x;
    uint4 fxo_ssa_659_0 = asuint((float4(f16tof32(asuint(r0.xxxx).x), f16tof32(asuint(r0.xxxx).y), f16tof32(asuint(r0.xxxx).z), f16tof32(asuint(r0.xxxx).w))));
    uint4 fxo_tmp_ssa_s47 = asuint((float4(f16tof32(asuint(r3.yyzy).x), f16tof32(asuint(r3.yyzy).y), f16tof32(asuint(r3.yyzy).z), f16tof32(asuint(r3.yyzy).w))));
    r9.yz = fxo_tmp_ssa_s47.yz;
    r10.y = fxo_ssa_659_0.y;
    r0.x = (r3.zzzz >> ((16u).xxxx & 31u)).x;
    uint4 fxo_ssa_676_0 = asuint((float4(f16tof32(asuint(r0.xxxx).x), f16tof32(asuint(r0.xxxx).y), f16tof32(asuint(r0.xxxx).z), f16tof32(asuint(r0.xxxx).w))));
    precise float4 fxo_tmp_precise_s48 = (asfloat(r7.xxyz) + asfloat(r9.xxyz));
    uint4 fxo_tmp_ssa_s49 = asuint((fxo_tmp_precise_s48));
    precise float4 fxo_tmp_precise_s50 = (asfloat(r5.xxyz) + asfloat(r9.xxyz));
    uint4 fxo_tmp_ssa_s51 = asuint((fxo_tmp_precise_s50));
    if (BlurIntensity == 0) {
        precise float4 fxo_tmp_precise_s52 = (asfloat(uint4(asuint(fxo_tmp_ssa_s51).y, asuint(fxo_tmp_ssa_s51).y, asuint(fxo_tmp_ssa_s51).z, asuint(fxo_tmp_ssa_s51).w)) * float4(0.0f, 0.21875f, 0.21875f, 0.21875f));
        uint4 fxo_tmp_ssa_s53 = asuint((fxo_tmp_precise_s52));
        precise float4 fxo_tmp_precise_s54 = mad(asfloat(r6.xxyz), float4(0.0f, 0.2734375f, 0.2734375f, 0.2734375f), asfloat(uint4(asuint(fxo_tmp_ssa_s53).y, asuint(fxo_tmp_ssa_s53).y, asuint(fxo_tmp_ssa_s53).z, asuint(fxo_tmp_ssa_s53).w)));
        uint4 fxo_tmp_ssa_s55 = asuint((fxo_tmp_precise_s54));
        precise float4 fxo_tmp_precise_s56 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).z, asuint(fxo_tmp_ssa_s49).w)), float4(0.0f, 0.109375f, 0.109375f, 0.109375f), asfloat(r1.yyzw));
        uint4 fxo_tmp_ssa_s57 = asuint((fxo_tmp_precise_s56));
        r1.yzw = asuint(fxo_tmp_ssa_s57).yzw;
        r2.xzw = asuint(fxo_tmp_ssa_s49).xzw;
        r4.yzw = asuint(fxo_tmp_ssa_s55).yzw;
    }
    else if (BlurIntensity == 1) {
        precise float4 fxo_tmp_precise_s152 = (asfloat(uint4(asuint(fxo_tmp_ssa_s51).y, asuint(fxo_tmp_ssa_s51).y, asuint(fxo_tmp_ssa_s51).z, asuint(fxo_tmp_ssa_s51).w)) * float4(0.0f, 0.1796875f, 0.1796875f, 0.1796875f));
        uint4 fxo_tmp_ssa_s153 = asuint((fxo_tmp_precise_s152));
        precise float4 fxo_tmp_precise_s154 = mad(asfloat(r6.xxyz), float4(0.0f, 0.1953125f, 0.1953125f, 0.1953125f), asfloat(uint4(asuint(fxo_tmp_ssa_s153).y, asuint(fxo_tmp_ssa_s153).y, asuint(fxo_tmp_ssa_s153).z, asuint(fxo_tmp_ssa_s153).w)));
        uint4 fxo_tmp_ssa_s155 = asuint((fxo_tmp_precise_s154));
        precise float4 fxo_tmp_precise_s156 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).z, asuint(fxo_tmp_ssa_s49).w)), float4(0.0f, 0.12890625f, 0.12890625f, 0.12890625f), asfloat(r1.yyzw));
        uint4 fxo_tmp_ssa_s157 = asuint((fxo_tmp_precise_s156));
        r1.yzw = asuint(fxo_tmp_ssa_s157).yzw;
        r2.xzw = asuint(fxo_tmp_ssa_s49).xzw;
        r4.yzw = asuint(fxo_tmp_ssa_s155).yzw;
    }
    else if (BlurIntensity == 2) {
        precise float4 fxo_tmp_precise_s237 = (asfloat(uint4(asuint(fxo_tmp_ssa_s51).y, asuint(fxo_tmp_ssa_s51).y, asuint(fxo_tmp_ssa_s51).z, asuint(fxo_tmp_ssa_s51).w)) * float4(0.0f, 0.15f, 0.15f, 0.15f));
        uint4 fxo_tmp_ssa_s238 = asuint((fxo_tmp_precise_s237));
        precise float4 fxo_tmp_precise_s239 = mad(asfloat(r6.xxyz), float4(0.0f, 0.3f, 0.3f, 0.3f), asfloat(uint4(asuint(fxo_tmp_ssa_s238).y, asuint(fxo_tmp_ssa_s238).y, asuint(fxo_tmp_ssa_s238).z, asuint(fxo_tmp_ssa_s238).w)));
        uint4 fxo_tmp_ssa_s240 = asuint((fxo_tmp_precise_s239));
        precise float4 fxo_tmp_precise_s241 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).z, asuint(fxo_tmp_ssa_s49).w)), float4(0.0f, 0.1f, 0.1f, 0.1f), asfloat(r1.yyzw));
        uint4 fxo_tmp_ssa_s242 = asuint((fxo_tmp_precise_s241));
        r1.yzw = asuint(fxo_tmp_ssa_s242).yzw;
        r2.xzw = asuint(fxo_tmp_ssa_s49).xzw;
        r4.yzw = asuint(fxo_tmp_ssa_s240).yzw;
    }
    else if (BlurIntensity == 3) {
        precise float4 fxo_tmp_precise_s322 = (asfloat(uint4(asuint(fxo_tmp_ssa_s51).y, asuint(fxo_tmp_ssa_s51).y, asuint(fxo_tmp_ssa_s51).z, asuint(fxo_tmp_ssa_s51).w)) * float4(0.0f, 0.2f, 0.2f, 0.2f));
        uint4 fxo_tmp_ssa_s323 = asuint((fxo_tmp_precise_s322));
        precise float4 fxo_tmp_precise_s324 = mad(asfloat(r6.xxyz), float4(0.0f, 0.25f, 0.25f, 0.25f), asfloat(uint4(asuint(fxo_tmp_ssa_s323).y, asuint(fxo_tmp_ssa_s323).y, asuint(fxo_tmp_ssa_s323).z, asuint(fxo_tmp_ssa_s323).w)));
        uint4 fxo_tmp_ssa_s325 = asuint((fxo_tmp_precise_s324));
        precise float4 fxo_tmp_precise_s241 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).z, asuint(fxo_tmp_ssa_s49).w)), float4(0.0f, 0.1f, 0.1f, 0.1f), asfloat(r1.yyzw));
        uint4 fxo_tmp_ssa_s242 = asuint((fxo_tmp_precise_s241));
        r1.yzw = asuint(fxo_tmp_ssa_s242).yzw;
        r2.xzw = asuint(fxo_tmp_ssa_s49).xzw;
        r4.yzw = asuint(fxo_tmp_ssa_s325).yzw;
    }
    else {
        precise float4 fxo_tmp_precise_s399 = (asfloat(uint4(asuint(fxo_tmp_ssa_s51).y, asuint(fxo_tmp_ssa_s51).y, asuint(fxo_tmp_ssa_s51).z, asuint(fxo_tmp_ssa_s51).w)) * float4(0.0f, 0.1f, 0.1f, 0.1f));
        uint4 fxo_tmp_ssa_s400 = asuint((fxo_tmp_precise_s399));
        precise float4 fxo_tmp_precise_s401 = mad(asfloat(r6.xxyz), float4(0.0f, 0.2f, 0.2f, 0.2f), asfloat(uint4(asuint(fxo_tmp_ssa_s400).y, asuint(fxo_tmp_ssa_s400).y, asuint(fxo_tmp_ssa_s400).z, asuint(fxo_tmp_ssa_s400).w)));
        uint4 fxo_tmp_ssa_s402 = asuint((fxo_tmp_precise_s401));
        precise float4 fxo_tmp_precise_s241 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).z, asuint(fxo_tmp_ssa_s49).w)), float4(0.0f, 0.1f, 0.1f, 0.1f), asfloat(r1.yyzw));
        uint4 fxo_tmp_ssa_s242 = asuint((fxo_tmp_precise_s241));
        r1.yzw = asuint(fxo_tmp_ssa_s242).yzw;
        r2.xzw = asuint(fxo_tmp_ssa_s49).xzw;
        r4.yzw = asuint(fxo_tmp_ssa_s402).yzw;
    }
    r10.z = fxo_ssa_676_0.z;
    r0.x = (r0.yyyy >> ((16u).xxxx & 31u)).x;
    uint4 fxo_ssa_736_0 = asuint((float4(f16tof32(asuint(r0.xxxx).x), f16tof32(asuint(r0.xxxx).y), f16tof32(asuint(r0.xxxx).z), f16tof32(asuint(r0.xxxx).w))));
    r6.x = fxo_ssa_736_0.x;
    r0.x = (r0.wwww >> ((16u).xxxx & 31u)).x;
    uint4 fxo_tmp_ssa_s58 = asuint((float4(f16tof32(asuint(r0.ywyy).x), f16tof32(asuint(r0.ywyy).y), f16tof32(asuint(r0.ywyy).z), f16tof32(asuint(r0.ywyy).w))));
    uint4 fxo_ssa_753_0 = asuint((float4(f16tof32(asuint(r0.xxxx).x), f16tof32(asuint(r0.xxxx).y), f16tof32(asuint(r0.xxxx).z), f16tof32(asuint(r0.xxxx).w))));
    r5.xy = fxo_tmp_ssa_s58.xy;
    r6.y = fxo_ssa_753_0.y;
    r0.x = (r1.xxxx >> ((16u).xxxx & 31u)).x;
    uint4 fxo_tmp_ssa_s59 = asuint((float4(f16tof32(asuint(r1.xxxx).x), f16tof32(asuint(r1.xxxx).y), f16tof32(asuint(r1.xxxx).z), f16tof32(asuint(r1.xxxx).w))));
    uint4 fxo_ssa_770_0 = asuint((float4(f16tof32(asuint(r0.xxxx).x), f16tof32(asuint(r0.xxxx).y), f16tof32(asuint(r0.xxxx).z), f16tof32(asuint(r0.xxxx).w))));
    precise float4 fxo_precise_775 = (asfloat(r10.xyxz) + asfloat(uint4(r6.x, r6.y, r6.x, fxo_ssa_770_0.z)));
    uint4 fxo_ssa_775_0 = asuint((fxo_precise_775));
    precise float4 fxo_tmp_precise_s62 = (asfloat(r8.xxyz) + asfloat(r10.xxyz));
    uint4 fxo_tmp_ssa_s63 = asuint((fxo_tmp_precise_s62));
    if (BlurIntensity == 0) {
        precise float4 fxo_tmp_precise_s64 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s63).x, asuint(fxo_tmp_ssa_s63).x, asuint(fxo_tmp_ssa_s63).z, asuint(fxo_tmp_ssa_s63).w)), float4(0.109375f, 0.0f, 0.109375f, 0.109375f), asfloat(r4.yyzw));
        uint4 fxo_tmp_ssa_s65 = asuint((fxo_tmp_precise_s64));
        precise float4 fxo_precise_801 = mad(asfloat(uint4(asuint(fxo_ssa_775_0).x, asuint(fxo_ssa_775_0).y, asuint(fxo_ssa_775_0).x, asuint(fxo_ssa_775_0).w)), float4(0.03125f, 0.03125f, 0.0f, 0.03125f), asfloat(r1.yzyw));
        uint4 fxo_ssa_801_0 = asuint((fxo_precise_801));
        uint4 fxo_tmp_ssa_s68 = asuint((float4(f16tof32(asuint(r3.xxwx).x), f16tof32(asuint(r3.xxwx).y), f16tof32(asuint(r3.xxwx).z), f16tof32(asuint(r3.xxwx).w))));
        r0.xy = asuint(fxo_ssa_801_0).xy;
        r0.w = asuint(fxo_ssa_801_0).w;
        r1.x = fxo_tmp_ssa_s68.x;
        r1.z = fxo_tmp_ssa_s68.z;
        r2.xzw = asuint(fxo_tmp_ssa_s65).xzw;
    }
    else if (BlurIntensity == 1) {
        precise float4 fxo_tmp_precise_s158 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s63).x, asuint(fxo_tmp_ssa_s63).x, asuint(fxo_tmp_ssa_s63).z, asuint(fxo_tmp_ssa_s63).w)), float4(0.12890625f, 0.0f, 0.12890625f, 0.12890625f), asfloat(r4.yyzw));
        uint4 fxo_tmp_ssa_s159 = asuint((fxo_tmp_precise_s158));
        precise float4 fxo_precise_801 = mad(asfloat(uint4(asuint(fxo_ssa_775_0).x, asuint(fxo_ssa_775_0).y, asuint(fxo_ssa_775_0).x, asuint(fxo_ssa_775_0).w)), float4(0.0703125f, 0.0703125f, 0.0f, 0.0703125f), asfloat(r1.yzyw));
        uint4 fxo_ssa_801_0 = asuint((fxo_precise_801));
        uint4 fxo_tmp_ssa_s68 = asuint((float4(f16tof32(asuint(r3.xxwx).x), f16tof32(asuint(r3.xxwx).y), f16tof32(asuint(r3.xxwx).z), f16tof32(asuint(r3.xxwx).w))));
        r0.xy = asuint(fxo_ssa_801_0).xy;
        r0.w = asuint(fxo_ssa_801_0).w;
        r1.x = fxo_tmp_ssa_s68.x;
        r1.z = fxo_tmp_ssa_s68.z;
        r2.xzw = asuint(fxo_tmp_ssa_s159).xzw;
    }
    else if (BlurIntensity == 2 || BlurIntensity == 3) {
        precise float4 fxo_tmp_precise_s243 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s63).x, asuint(fxo_tmp_ssa_s63).x, asuint(fxo_tmp_ssa_s63).z, asuint(fxo_tmp_ssa_s63).w)), float4(0.1f, 0.0f, 0.1f, 0.1f), asfloat(r4.yyzw));
        uint4 fxo_tmp_ssa_s244 = asuint((fxo_tmp_precise_s243));
        precise float4 fxo_precise_801 = mad(asfloat(uint4(asuint(fxo_ssa_775_0).x, asuint(fxo_ssa_775_0).y, asuint(fxo_ssa_775_0).x, asuint(fxo_ssa_775_0).w)), float4(0.05f, 0.05f, 0.0f, 0.05f), asfloat(r1.yzyw));
        uint4 fxo_ssa_801_0 = asuint((fxo_precise_801));
        uint4 fxo_tmp_ssa_s68 = asuint((float4(f16tof32(asuint(r3.xxwx).x), f16tof32(asuint(r3.xxwx).y), f16tof32(asuint(r3.xxwx).z), f16tof32(asuint(r3.xxwx).w))));
        r0.xy = asuint(fxo_ssa_801_0).xy;
        r0.w = asuint(fxo_ssa_801_0).w;
        r1.x = fxo_tmp_ssa_s68.x;
        r1.z = fxo_tmp_ssa_s68.z;
        r2.xzw = asuint(fxo_tmp_ssa_s244).xzw;
    }
    else {
        precise float4 fxo_tmp_precise_s243 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s63).x, asuint(fxo_tmp_ssa_s63).x, asuint(fxo_tmp_ssa_s63).z, asuint(fxo_tmp_ssa_s63).w)), float4(0.1f, 0.0f, 0.1f, 0.1f), asfloat(r4.yyzw));
        uint4 fxo_tmp_ssa_s244 = asuint((fxo_tmp_precise_s243));
        precise float4 fxo_precise_801 = mad(asfloat(uint4(asuint(fxo_ssa_775_0).x, asuint(fxo_ssa_775_0).y, asuint(fxo_ssa_775_0).x, asuint(fxo_ssa_775_0).w)), float4(0.1f, 0.1f, 0.0f, 0.1f), asfloat(r1.yzyw));
        uint4 fxo_ssa_801_0 = asuint((fxo_precise_801));
        uint4 fxo_tmp_ssa_s68 = asuint((float4(f16tof32(asuint(r3.xxwx).x), f16tof32(asuint(r3.xxwx).y), f16tof32(asuint(r3.xxwx).z), f16tof32(asuint(r3.xxwx).w))));
        r0.xy = asuint(fxo_ssa_801_0).xy;
        r0.w = asuint(fxo_ssa_801_0).w;
        r1.x = fxo_tmp_ssa_s68.x;
        r1.z = fxo_tmp_ssa_s68.z;
        r2.xzw = asuint(fxo_tmp_ssa_s244).xzw;
    }
    r5.z = fxo_tmp_ssa_s59.z;
    r6.z = fxo_ssa_770_0.z;
    r1.w = (r3.xxxx >> ((16u).xxxx & 31u)).w;
    uint4 fxo_ssa_825_0 = asuint((float4(f16tof32(asuint(r1.wwww).x), f16tof32(asuint(r1.wwww).y), f16tof32(asuint(r1.wwww).z), f16tof32(asuint(r1.wwww).w))));
    uint4 fxo_tmp_ssa_s69 = asuint((float4(f16tof32(asuint(r4.xxxx).x), f16tof32(asuint(r4.xxxx).y), f16tof32(asuint(r4.xxxx).z), f16tof32(asuint(r4.xxxx).w))));
    r1.y = fxo_tmp_ssa_s69.y;
    r3.x = fxo_ssa_825_0.x;
    r1.w = (r4.xxxx >> ((16u).xxxx & 31u)).w;
    uint4 fxo_ssa_842_0 = asuint((float4(f16tof32(asuint(r1.wwww).x), f16tof32(asuint(r1.wwww).y), f16tof32(asuint(r1.wwww).z), f16tof32(asuint(r1.wwww).w))));
    r3.y = fxo_ssa_842_0.y;
    r1.w = (r3.wwww >> ((16u).xxxx & 31u)).w;
    uint4 fxo_ssa_854_0 = asuint((float4(f16tof32(asuint(r1.wwww).x), f16tof32(asuint(r1.wwww).y), f16tof32(asuint(r1.wwww).z), f16tof32(asuint(r1.wwww).w))));
    precise float4 fxo_precise_859 = (asfloat(uint4(r3.x, r3.y, fxo_ssa_854_0.z, r3.x)) + asfloat(r6.xyzx));
    uint4 fxo_ssa_859_0 = asuint((fxo_precise_859));
    precise float4 fxo_tmp_precise_s72 = (asfloat(r1.xyzx) + asfloat(r5.xyzx));
    uint4 fxo_tmp_ssa_s73 = asuint((fxo_tmp_precise_s72));
    precise float4 fxo_tmp_precise_s74 = (asfloat(r1.xyzx) + asfloat(r7.xyzx));
    uint4 fxo_tmp_ssa_s75 = asuint((fxo_tmp_precise_s74));
    if (BlurIntensity == 0) {
        precise float4 fxo_tmp_precise_s76 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s75).x, asuint(fxo_tmp_ssa_s75).y, asuint(fxo_tmp_ssa_s75).z, asuint(fxo_tmp_ssa_s75).x)), float4(0.03125f, 0.03125f, 0.03125f, 0.0f), asfloat(r2.xzwx));
        uint4 fxo_tmp_ssa_s77 = asuint((fxo_tmp_precise_s76));
        precise float4 fxo_precise_892 = mad(asfloat(uint4(asuint(fxo_ssa_859_0).x, asuint(fxo_ssa_859_0).y, asuint(fxo_ssa_859_0).z, asuint(fxo_ssa_859_0).x)), float4(0.00390625f, 0.00390625f, 0.00390625f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s77).x, asuint(fxo_tmp_ssa_s77).y, asuint(fxo_tmp_ssa_s77).z, asuint(fxo_tmp_ssa_s77).x)));
        uint4 fxo_ssa_892_0 = asuint((fxo_precise_892));
        precise float4 fxo_tmp_precise_s80 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s73).x, asuint(fxo_tmp_ssa_s73).y, asuint(fxo_tmp_ssa_s73).x, asuint(fxo_tmp_ssa_s73).z)), float4(0.00390625f, 0.00390625f, 0.0f, 0.00390625f), asfloat(r0.xyxw));
        uint4 fxo_tmp_ssa_s81 = asuint((fxo_tmp_precise_s80));
        fxo_shared_0_0[asuint(uint4(r0.z, r0.z, r0.z, r0.z)).x].words[(0u >> 2u) + 0u] = asuint(uint4(asuint(fxo_tmp_ssa_s81).x, asuint(fxo_tmp_ssa_s81).x, asuint(fxo_tmp_ssa_s81).x, asuint(fxo_tmp_ssa_s81).x)).x;
        fxo_shared_0_1[asuint(uint4(r0.z, r0.z, r0.z, r0.z)).x].words[(0u >> 2u) + 0u] = asuint(uint4(asuint(fxo_tmp_ssa_s81).y, asuint(fxo_tmp_ssa_s81).y, asuint(fxo_tmp_ssa_s81).y, asuint(fxo_tmp_ssa_s81).y)).x;
        fxo_shared_0_2[asuint(uint4(r0.z, r0.z, r0.z, r0.z)).x].words[(0u >> 2u) + 0u] = asuint(uint4(asuint(fxo_tmp_ssa_s81).w, asuint(fxo_tmp_ssa_s81).w, asuint(fxo_tmp_ssa_s81).w, asuint(fxo_tmp_ssa_s81).w)).x;
        r0.xy = asuint(fxo_tmp_ssa_s81).xy;
        r0.w = asuint(fxo_tmp_ssa_s81).w;
        r1.xyz = asuint(fxo_ssa_892_0).xyz;
    }
    else if (BlurIntensity == 1) {
        precise float4 fxo_tmp_precise_s162 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s75).x, asuint(fxo_tmp_ssa_s75).y, asuint(fxo_tmp_ssa_s75).z, asuint(fxo_tmp_ssa_s75).x)), float4(0.0703125f, 0.0703125f, 0.0703125f, 0.0f), asfloat(r2.xzwx));
        uint4 fxo_tmp_ssa_s163 = asuint((fxo_tmp_precise_s162));
        precise float4 fxo_precise_892 = mad(asfloat(uint4(asuint(fxo_ssa_859_0).x, asuint(fxo_ssa_859_0).y, asuint(fxo_ssa_859_0).z, asuint(fxo_ssa_859_0).x)), float4(0.0234375f, 0.0234375f, 0.0234375f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s163).x, asuint(fxo_tmp_ssa_s163).y, asuint(fxo_tmp_ssa_s163).z, asuint(fxo_tmp_ssa_s163).x)));
        uint4 fxo_ssa_892_0 = asuint((fxo_precise_892));
        precise float4 fxo_tmp_precise_s166 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s73).x, asuint(fxo_tmp_ssa_s73).y, asuint(fxo_tmp_ssa_s73).x, asuint(fxo_tmp_ssa_s73).z)), float4(0.0234375f, 0.0234375f, 0.0f, 0.0234375f), asfloat(r0.xyxw));
        uint4 fxo_tmp_ssa_s167 = asuint((fxo_tmp_precise_s166));
        fxo_shared_1_0[asuint(uint4(r0.z, r0.z, r0.z, r0.z)).x].words[(0u >> 2u) + 0u] = asuint(uint4(asuint(fxo_tmp_ssa_s167).x, asuint(fxo_tmp_ssa_s167).x, asuint(fxo_tmp_ssa_s167).x, asuint(fxo_tmp_ssa_s167).x)).x;
        fxo_shared_1_1[asuint(uint4(r0.z, r0.z, r0.z, r0.z)).x].words[(0u >> 2u) + 0u] = asuint(uint4(asuint(fxo_tmp_ssa_s167).y, asuint(fxo_tmp_ssa_s167).y, asuint(fxo_tmp_ssa_s167).y, asuint(fxo_tmp_ssa_s167).y)).x;
        fxo_shared_1_2[asuint(uint4(r0.z, r0.z, r0.z, r0.z)).x].words[(0u >> 2u) + 0u] = asuint(uint4(asuint(fxo_tmp_ssa_s167).w, asuint(fxo_tmp_ssa_s167).w, asuint(fxo_tmp_ssa_s167).w, asuint(fxo_tmp_ssa_s167).w)).x;
        r0.xy = asuint(fxo_tmp_ssa_s167).xy;
        r0.w = asuint(fxo_tmp_ssa_s167).w;
        r1.xyz = asuint(fxo_ssa_892_0).xyz;
    }
    else if (BlurIntensity == 2) {
        precise float4 fxo_tmp_precise_s247 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s75).x, asuint(fxo_tmp_ssa_s75).y, asuint(fxo_tmp_ssa_s75).z, asuint(fxo_tmp_ssa_s75).x)), float4(0.05f, 0.05f, 0.05f, 0.0f), asfloat(r2.xzwx));
        uint4 fxo_tmp_ssa_s248 = asuint((fxo_tmp_precise_s247));
        precise float4 fxo_precise_892 = mad(asfloat(uint4(asuint(fxo_ssa_859_0).x, asuint(fxo_ssa_859_0).y, asuint(fxo_ssa_859_0).z, asuint(fxo_ssa_859_0).x)), float4(0.05f, 0.05f, 0.05f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s248).x, asuint(fxo_tmp_ssa_s248).y, asuint(fxo_tmp_ssa_s248).z, asuint(fxo_tmp_ssa_s248).x)));
        uint4 fxo_ssa_892_0 = asuint((fxo_precise_892));
        precise float4 fxo_tmp_precise_s251 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s73).x, asuint(fxo_tmp_ssa_s73).y, asuint(fxo_tmp_ssa_s73).x, asuint(fxo_tmp_ssa_s73).z)), float4(0.05f, 0.05f, 0.0f, 0.05f), asfloat(r0.xyxw));
        uint4 fxo_tmp_ssa_s252 = asuint((fxo_tmp_precise_s251));
        fxo_shared_2_0[asuint(uint4(r0.z, r0.z, r0.z, r0.z)).x].words[(0u >> 2u) + 0u] = asuint(uint4(asuint(fxo_tmp_ssa_s252).x, asuint(fxo_tmp_ssa_s252).x, asuint(fxo_tmp_ssa_s252).x, asuint(fxo_tmp_ssa_s252).x)).x;
        fxo_shared_2_1[asuint(uint4(r0.z, r0.z, r0.z, r0.z)).x].words[(0u >> 2u) + 0u] = asuint(uint4(asuint(fxo_tmp_ssa_s252).y, asuint(fxo_tmp_ssa_s252).y, asuint(fxo_tmp_ssa_s252).y, asuint(fxo_tmp_ssa_s252).y)).x;
        fxo_shared_2_2[asuint(uint4(r0.z, r0.z, r0.z, r0.z)).x].words[(0u >> 2u) + 0u] = asuint(uint4(asuint(fxo_tmp_ssa_s252).w, asuint(fxo_tmp_ssa_s252).w, asuint(fxo_tmp_ssa_s252).w, asuint(fxo_tmp_ssa_s252).w)).x;
        r0.xy = asuint(fxo_tmp_ssa_s252).xy;
        r0.w = asuint(fxo_tmp_ssa_s252).w;
        r1.xyz = asuint(fxo_ssa_892_0).xyz;
    }
    else if (BlurIntensity == 3) {
        precise float4 fxo_tmp_precise_s247 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s75).x, asuint(fxo_tmp_ssa_s75).y, asuint(fxo_tmp_ssa_s75).z, asuint(fxo_tmp_ssa_s75).x)), float4(0.05f, 0.05f, 0.05f, 0.0f), asfloat(r2.xzwx));
        uint4 fxo_tmp_ssa_s248 = asuint((fxo_tmp_precise_s247));
        precise float4 fxo_precise_892 = mad(asfloat(uint4(asuint(fxo_ssa_859_0).x, asuint(fxo_ssa_859_0).y, asuint(fxo_ssa_859_0).z, asuint(fxo_ssa_859_0).x)), float4(0.025f, 0.025f, 0.025f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s248).x, asuint(fxo_tmp_ssa_s248).y, asuint(fxo_tmp_ssa_s248).z, asuint(fxo_tmp_ssa_s248).x)));
        uint4 fxo_ssa_892_0 = asuint((fxo_precise_892));
        precise float4 fxo_tmp_precise_s328 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s73).x, asuint(fxo_tmp_ssa_s73).y, asuint(fxo_tmp_ssa_s73).x, asuint(fxo_tmp_ssa_s73).z)), float4(0.025f, 0.025f, 0.0f, 0.025f), asfloat(r0.xyxw));
        uint4 fxo_tmp_ssa_s329 = asuint((fxo_tmp_precise_s328));
        fxo_shared_3_0[asuint(uint4(r0.z, r0.z, r0.z, r0.z)).x].words[(0u >> 2u) + 0u] = asuint(uint4(asuint(fxo_tmp_ssa_s329).x, asuint(fxo_tmp_ssa_s329).x, asuint(fxo_tmp_ssa_s329).x, asuint(fxo_tmp_ssa_s329).x)).x;
        fxo_shared_3_1[asuint(uint4(r0.z, r0.z, r0.z, r0.z)).x].words[(0u >> 2u) + 0u] = asuint(uint4(asuint(fxo_tmp_ssa_s329).y, asuint(fxo_tmp_ssa_s329).y, asuint(fxo_tmp_ssa_s329).y, asuint(fxo_tmp_ssa_s329).y)).x;
        fxo_shared_3_2[asuint(uint4(r0.z, r0.z, r0.z, r0.z)).x].words[(0u >> 2u) + 0u] = asuint(uint4(asuint(fxo_tmp_ssa_s329).w, asuint(fxo_tmp_ssa_s329).w, asuint(fxo_tmp_ssa_s329).w, asuint(fxo_tmp_ssa_s329).w)).x;
        r0.xy = asuint(fxo_tmp_ssa_s329).xy;
        r0.w = asuint(fxo_tmp_ssa_s329).w;
        r1.xyz = asuint(fxo_ssa_892_0).xyz;
    }
    else {
        precise float4 fxo_tmp_precise_s405 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s75).x, asuint(fxo_tmp_ssa_s75).y, asuint(fxo_tmp_ssa_s75).z, asuint(fxo_tmp_ssa_s75).x)), float4(0.1f, 0.1f, 0.1f, 0.0f), asfloat(r2.xzwx));
        uint4 fxo_tmp_ssa_s406 = asuint((fxo_tmp_precise_s405));
        precise float4 fxo_precise_892 = mad(asfloat(uint4(asuint(fxo_ssa_859_0).x, asuint(fxo_ssa_859_0).y, asuint(fxo_ssa_859_0).z, asuint(fxo_ssa_859_0).x)), float4(0.1f, 0.1f, 0.1f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s406).x, asuint(fxo_tmp_ssa_s406).y, asuint(fxo_tmp_ssa_s406).z, asuint(fxo_tmp_ssa_s406).x)));
        uint4 fxo_ssa_892_0 = asuint((fxo_precise_892));
        precise float4 fxo_tmp_precise_s409 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s73).x, asuint(fxo_tmp_ssa_s73).y, asuint(fxo_tmp_ssa_s73).x, asuint(fxo_tmp_ssa_s73).z)), float4(0.1f, 0.1f, 0.0f, 0.1f), asfloat(r0.xyxw));
        uint4 fxo_tmp_ssa_s410 = asuint((fxo_tmp_precise_s409));
        fxo_shared_4_0[asuint(uint4(r0.z, r0.z, r0.z, r0.z)).x].words[(0u >> 2u) + 0u] = asuint(uint4(asuint(fxo_tmp_ssa_s410).x, asuint(fxo_tmp_ssa_s410).x, asuint(fxo_tmp_ssa_s410).x, asuint(fxo_tmp_ssa_s410).x)).x;
        fxo_shared_4_1[asuint(uint4(r0.z, r0.z, r0.z, r0.z)).x].words[(0u >> 2u) + 0u] = asuint(uint4(asuint(fxo_tmp_ssa_s410).y, asuint(fxo_tmp_ssa_s410).y, asuint(fxo_tmp_ssa_s410).y, asuint(fxo_tmp_ssa_s410).y)).x;
        fxo_shared_4_2[asuint(uint4(r0.z, r0.z, r0.z, r0.z)).x].words[(0u >> 2u) + 0u] = asuint(uint4(asuint(fxo_tmp_ssa_s410).w, asuint(fxo_tmp_ssa_s410).w, asuint(fxo_tmp_ssa_s410).w, asuint(fxo_tmp_ssa_s410).w)).x;
        r0.xy = asuint(fxo_tmp_ssa_s410).xy;
        r0.w = asuint(fxo_tmp_ssa_s410).w;
        r1.xyz = asuint(fxo_ssa_892_0).xyz;
    }
    r3.xyz = asuint(fxo_ssa_859_0).xyz;
    r4.xyz = asuint(fxo_tmp_ssa_s73).xyz;
    r0.x = (asint((r0.zzzz + (1u).xxxx))).x;
    if (BlurIntensity == 0) {
        fxo_shared_0_0[asuint(r0.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.xxxx).x;
        fxo_shared_0_1[asuint(r0.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.yyyy).x;
        fxo_shared_0_2[asuint(r0.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.zzzz).x;
    }
    else if (BlurIntensity == 1) {
        fxo_shared_1_0[asuint(r0.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.xxxx).x;
        fxo_shared_1_1[asuint(r0.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.yyyy).x;
        fxo_shared_1_2[asuint(r0.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.zzzz).x;
    }
    else if (BlurIntensity == 2) {
        fxo_shared_2_0[asuint(r0.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.xxxx).x;
        fxo_shared_2_1[asuint(r0.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.yyyy).x;
        fxo_shared_2_2[asuint(r0.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.zzzz).x;
    }
    else if (BlurIntensity == 3) {
        fxo_shared_3_0[asuint(r0.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.xxxx).x;
        fxo_shared_3_1[asuint(r0.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.yyyy).x;
        fxo_shared_3_2[asuint(r0.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.zzzz).x;
    }
    else {
        fxo_shared_4_0[asuint(r0.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.xxxx).x;
        fxo_shared_4_1[asuint(r0.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.yyyy).x;
        fxo_shared_4_2[asuint(r0.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.zzzz).x;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.xyzw = (asint((r2.yyyy + uint4(8u, 16u, 24u, 32u)))).xyzw;
    if (BlurIntensity == 0) {
        uint4 fxo_ssa_988_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_ssa_997_0 = asuint((asfloat(uint4(fxo_shared_0_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_ssa_1006_0 = asuint((asfloat(uint4(fxo_shared_0_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        r1.x = fxo_ssa_988_0.x;
        r1.y = fxo_ssa_997_0.y;
        r1.z = fxo_ssa_1006_0.z;
    }
    else if (BlurIntensity == 1) {
        uint4 fxo_ssa_988_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_ssa_997_0 = asuint((asfloat(uint4(fxo_shared_1_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_ssa_1006_0 = asuint((asfloat(uint4(fxo_shared_1_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        r1.x = fxo_ssa_988_0.x;
        r1.y = fxo_ssa_997_0.y;
        r1.z = fxo_ssa_1006_0.z;
    }
    else if (BlurIntensity == 2) {
        uint4 fxo_ssa_988_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_ssa_997_0 = asuint((asfloat(uint4(fxo_shared_2_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_ssa_1006_0 = asuint((asfloat(uint4(fxo_shared_2_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        r1.x = fxo_ssa_988_0.x;
        r1.y = fxo_ssa_997_0.y;
        r1.z = fxo_ssa_1006_0.z;
    }
    else if (BlurIntensity == 3) {
        uint4 fxo_ssa_988_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_ssa_997_0 = asuint((asfloat(uint4(fxo_shared_3_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_ssa_1006_0 = asuint((asfloat(uint4(fxo_shared_3_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        r1.x = fxo_ssa_988_0.x;
        r1.y = fxo_ssa_997_0.y;
        r1.z = fxo_ssa_1006_0.z;
    }
    else {
        uint4 fxo_ssa_988_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_ssa_997_0 = asuint((asfloat(uint4(fxo_shared_4_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_ssa_1006_0 = asuint((asfloat(uint4(fxo_shared_4_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        r1.x = fxo_ssa_988_0.x;
        r1.y = fxo_ssa_997_0.y;
        r1.z = fxo_ssa_1006_0.z;
    }
    r2.xzw = (asint((r2.yyyy + uint4(40u, 0u, 48u, 56u)))).xzw;
    if (BlurIntensity == 0) {
        uint4 fxo_tmp_ssa_s85 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s86 = asuint((asfloat(uint4(fxo_shared_0_1[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s87 = asuint((asfloat(uint4(fxo_shared_0_2[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s88 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s89 = asuint((asfloat(uint4(fxo_shared_0_1[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s90 = asuint((asfloat(uint4(fxo_shared_0_2[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        precise float4 fxo_tmp_precise_s91 = (asfloat(uint4(fxo_tmp_ssa_s85.x, fxo_tmp_ssa_s86.y, fxo_tmp_ssa_s87.z, fxo_tmp_ssa_s85.x)) + asfloat(uint4(fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s89.y, fxo_tmp_ssa_s90.z, fxo_tmp_ssa_s88.x)));
        uint4 fxo_tmp_ssa_s92 = asuint((fxo_tmp_precise_s91));
        uint4 fxo_tmp_expr_s93 = asuint(fxo_tmp_ssa_s92);
        precise float4 fxo_tmp_precise_s94 = (asfloat(uint4(fxo_tmp_expr_s93.x, fxo_tmp_expr_s93.y, fxo_tmp_expr_s93.z, fxo_tmp_expr_s93.x)) * float4(0.21875f, 0.21875f, 0.21875f, 0.0f));
        uint4 fxo_tmp_ssa_s95 = asuint((fxo_tmp_precise_s94));
        uint4 fxo_tmp_expr_s96 = asuint(fxo_tmp_ssa_s95);
        precise float4 fxo_tmp_precise_s97 = mad(asfloat(r1.xyzx), float4(0.2734375f, 0.2734375f, 0.2734375f, 0.0f), asfloat(uint4(fxo_tmp_expr_s96.x, fxo_tmp_expr_s96.y, fxo_tmp_expr_s96.z, fxo_tmp_expr_s96.x)));
        uint4 fxo_tmp_ssa_s98 = asuint((fxo_tmp_precise_s97));
        uint4 fxo_tmp_ssa_s99 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s100 = asuint((asfloat(uint4(fxo_shared_0_1[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s101 = asuint((asfloat(uint4(fxo_shared_0_2[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s102 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s103 = asuint((asfloat(uint4(fxo_shared_0_1[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s104 = asuint((asfloat(uint4(fxo_shared_0_2[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        precise float4 fxo_tmp_precise_s105 = (asfloat(uint4(fxo_tmp_ssa_s99.x, fxo_tmp_ssa_s99.x, fxo_tmp_ssa_s100.y, fxo_tmp_ssa_s101.z)) + asfloat(uint4(fxo_tmp_ssa_s102.x, fxo_tmp_ssa_s102.x, fxo_tmp_ssa_s103.y, fxo_tmp_ssa_s104.z)));
        uint4 fxo_tmp_ssa_s106 = asuint((fxo_tmp_precise_s105));
        uint4 fxo_tmp_expr_s107 = asuint(fxo_tmp_ssa_s106);
        uint4 fxo_tmp_expr_s108 = asuint(fxo_tmp_ssa_s98);
        precise float4 fxo_tmp_precise_s109 = mad(asfloat(uint4(fxo_tmp_expr_s107.y, fxo_tmp_expr_s107.y, fxo_tmp_expr_s107.z, fxo_tmp_expr_s107.w)), float4(0.0f, 0.109375f, 0.109375f, 0.109375f), asfloat(uint4(fxo_tmp_expr_s108.x, fxo_tmp_expr_s108.x, fxo_tmp_expr_s108.y, fxo_tmp_expr_s108.z)));
        uint4 fxo_tmp_ssa_s110 = asuint((fxo_tmp_precise_s109));
        uint4 fxo_tmp_ssa_s111 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s112 = asuint((asfloat(uint4(fxo_shared_0_1[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s113 = asuint((asfloat(uint4(fxo_shared_0_2[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s114 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s115 = asuint((asfloat(uint4(fxo_shared_0_1[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s116 = asuint((asfloat(uint4(fxo_shared_0_2[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        precise float4 fxo_tmp_precise_s117 = (asfloat(uint4(fxo_tmp_ssa_s111.x, fxo_tmp_ssa_s112.y, fxo_tmp_ssa_s113.z, fxo_tmp_ssa_s111.x)) + asfloat(uint4(fxo_tmp_ssa_s114.x, fxo_tmp_ssa_s115.y, fxo_tmp_ssa_s116.z, fxo_tmp_ssa_s114.x)));
        uint4 fxo_tmp_ssa_s118 = asuint((fxo_tmp_precise_s117));
        uint4 fxo_tmp_expr_s119 = asuint(fxo_tmp_ssa_s118);
        uint4 fxo_tmp_expr_s120 = asuint(fxo_tmp_ssa_s110);
        precise float4 fxo_tmp_precise_s121 = mad(asfloat(uint4(fxo_tmp_expr_s119.x, fxo_tmp_expr_s119.y, fxo_tmp_expr_s119.z, fxo_tmp_expr_s119.x)), float4(0.03125f, 0.03125f, 0.03125f, 0.0f), asfloat(uint4(fxo_tmp_expr_s120.y, fxo_tmp_expr_s120.z, fxo_tmp_expr_s120.w, fxo_tmp_expr_s120.y)));
        uint4 fxo_tmp_ssa_s122 = asuint((fxo_tmp_precise_s121));
        uint4 fxo_tmp_ssa_s123 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s124 = asuint((asfloat(uint4(fxo_shared_0_1[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s125 = asuint((asfloat(uint4(fxo_shared_0_2[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        r0.xyz = asuint(fxo_tmp_ssa_s122).xyz;
        r0.w = asuint(fxo_tmp_ssa_s110).w;
        r1.x = fxo_tmp_ssa_s123.x;
        r1.y = fxo_tmp_ssa_s124.y;
        r1.z = fxo_tmp_ssa_s125.z;
        r3.x = fxo_tmp_ssa_s114.x;
        r3.y = fxo_tmp_ssa_s115.y;
        r3.z = fxo_tmp_ssa_s116.z;
        r4.x = fxo_tmp_ssa_s102.x;
        r4.y = fxo_tmp_ssa_s103.y;
        r4.z = fxo_tmp_ssa_s104.z;
    }
    else if (BlurIntensity == 1) {
        uint4 fxo_tmp_ssa_s171 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s172 = asuint((asfloat(uint4(fxo_shared_1_1[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s173 = asuint((asfloat(uint4(fxo_shared_1_2[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s174 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s175 = asuint((asfloat(uint4(fxo_shared_1_1[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s176 = asuint((asfloat(uint4(fxo_shared_1_2[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        precise float4 fxo_tmp_precise_s177 = (asfloat(uint4(fxo_tmp_ssa_s171.x, fxo_tmp_ssa_s172.y, fxo_tmp_ssa_s173.z, fxo_tmp_ssa_s171.x)) + asfloat(uint4(fxo_tmp_ssa_s174.x, fxo_tmp_ssa_s175.y, fxo_tmp_ssa_s176.z, fxo_tmp_ssa_s174.x)));
        uint4 fxo_tmp_ssa_s178 = asuint((fxo_tmp_precise_s177));
        uint4 fxo_tmp_expr_s179 = asuint(fxo_tmp_ssa_s178);
        precise float4 fxo_tmp_precise_s180 = (asfloat(uint4(fxo_tmp_expr_s179.x, fxo_tmp_expr_s179.y, fxo_tmp_expr_s179.z, fxo_tmp_expr_s179.x)) * float4(0.1796875f, 0.1796875f, 0.1796875f, 0.0f));
        uint4 fxo_tmp_ssa_s181 = asuint((fxo_tmp_precise_s180));
        uint4 fxo_tmp_expr_s182 = asuint(fxo_tmp_ssa_s181);
        precise float4 fxo_tmp_precise_s183 = mad(asfloat(r1.xyzx), float4(0.1953125f, 0.1953125f, 0.1953125f, 0.0f), asfloat(uint4(fxo_tmp_expr_s182.x, fxo_tmp_expr_s182.y, fxo_tmp_expr_s182.z, fxo_tmp_expr_s182.x)));
        uint4 fxo_tmp_ssa_s184 = asuint((fxo_tmp_precise_s183));
        uint4 fxo_tmp_ssa_s185 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s186 = asuint((asfloat(uint4(fxo_shared_1_1[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s187 = asuint((asfloat(uint4(fxo_shared_1_2[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s188 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s189 = asuint((asfloat(uint4(fxo_shared_1_1[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s190 = asuint((asfloat(uint4(fxo_shared_1_2[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        precise float4 fxo_tmp_precise_s191 = (asfloat(uint4(fxo_tmp_ssa_s185.x, fxo_tmp_ssa_s185.x, fxo_tmp_ssa_s186.y, fxo_tmp_ssa_s187.z)) + asfloat(uint4(fxo_tmp_ssa_s188.x, fxo_tmp_ssa_s188.x, fxo_tmp_ssa_s189.y, fxo_tmp_ssa_s190.z)));
        uint4 fxo_tmp_ssa_s192 = asuint((fxo_tmp_precise_s191));
        uint4 fxo_tmp_expr_s193 = asuint(fxo_tmp_ssa_s192);
        uint4 fxo_tmp_expr_s194 = asuint(fxo_tmp_ssa_s184);
        precise float4 fxo_tmp_precise_s195 = mad(asfloat(uint4(fxo_tmp_expr_s193.y, fxo_tmp_expr_s193.y, fxo_tmp_expr_s193.z, fxo_tmp_expr_s193.w)), float4(0.0f, 0.12890625f, 0.12890625f, 0.12890625f), asfloat(uint4(fxo_tmp_expr_s194.x, fxo_tmp_expr_s194.x, fxo_tmp_expr_s194.y, fxo_tmp_expr_s194.z)));
        uint4 fxo_tmp_ssa_s196 = asuint((fxo_tmp_precise_s195));
        uint4 fxo_tmp_ssa_s197 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s198 = asuint((asfloat(uint4(fxo_shared_1_1[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s199 = asuint((asfloat(uint4(fxo_shared_1_2[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s200 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s201 = asuint((asfloat(uint4(fxo_shared_1_1[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s202 = asuint((asfloat(uint4(fxo_shared_1_2[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        precise float4 fxo_tmp_precise_s203 = (asfloat(uint4(fxo_tmp_ssa_s197.x, fxo_tmp_ssa_s198.y, fxo_tmp_ssa_s199.z, fxo_tmp_ssa_s197.x)) + asfloat(uint4(fxo_tmp_ssa_s200.x, fxo_tmp_ssa_s201.y, fxo_tmp_ssa_s202.z, fxo_tmp_ssa_s200.x)));
        uint4 fxo_tmp_ssa_s204 = asuint((fxo_tmp_precise_s203));
        uint4 fxo_tmp_expr_s205 = asuint(fxo_tmp_ssa_s204);
        uint4 fxo_tmp_expr_s206 = asuint(fxo_tmp_ssa_s196);
        precise float4 fxo_tmp_precise_s207 = mad(asfloat(uint4(fxo_tmp_expr_s205.x, fxo_tmp_expr_s205.y, fxo_tmp_expr_s205.z, fxo_tmp_expr_s205.x)), float4(0.0703125f, 0.0703125f, 0.0703125f, 0.0f), asfloat(uint4(fxo_tmp_expr_s206.y, fxo_tmp_expr_s206.z, fxo_tmp_expr_s206.w, fxo_tmp_expr_s206.y)));
        uint4 fxo_tmp_ssa_s208 = asuint((fxo_tmp_precise_s207));
        uint4 fxo_tmp_ssa_s209 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s210 = asuint((asfloat(uint4(fxo_shared_1_1[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s211 = asuint((asfloat(uint4(fxo_shared_1_2[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        r0.xyz = asuint(fxo_tmp_ssa_s208).xyz;
        r0.w = asuint(fxo_tmp_ssa_s196).w;
        r1.x = fxo_tmp_ssa_s209.x;
        r1.y = fxo_tmp_ssa_s210.y;
        r1.z = fxo_tmp_ssa_s211.z;
        r3.x = fxo_tmp_ssa_s200.x;
        r3.y = fxo_tmp_ssa_s201.y;
        r3.z = fxo_tmp_ssa_s202.z;
        r4.x = fxo_tmp_ssa_s188.x;
        r4.y = fxo_tmp_ssa_s189.y;
        r4.z = fxo_tmp_ssa_s190.z;
    }
    else if (BlurIntensity == 2) {
        uint4 fxo_tmp_ssa_s256 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s257 = asuint((asfloat(uint4(fxo_shared_2_1[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s258 = asuint((asfloat(uint4(fxo_shared_2_2[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s259 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s260 = asuint((asfloat(uint4(fxo_shared_2_1[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s261 = asuint((asfloat(uint4(fxo_shared_2_2[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        precise float4 fxo_tmp_precise_s262 = (asfloat(uint4(fxo_tmp_ssa_s256.x, fxo_tmp_ssa_s257.y, fxo_tmp_ssa_s258.z, fxo_tmp_ssa_s256.x)) + asfloat(uint4(fxo_tmp_ssa_s259.x, fxo_tmp_ssa_s260.y, fxo_tmp_ssa_s261.z, fxo_tmp_ssa_s259.x)));
        uint4 fxo_tmp_ssa_s263 = asuint((fxo_tmp_precise_s262));
        uint4 fxo_tmp_expr_s264 = asuint(fxo_tmp_ssa_s263);
        precise float4 fxo_tmp_precise_s265 = (asfloat(uint4(fxo_tmp_expr_s264.x, fxo_tmp_expr_s264.y, fxo_tmp_expr_s264.z, fxo_tmp_expr_s264.x)) * float4(0.15f, 0.15f, 0.15f, 0.0f));
        uint4 fxo_tmp_ssa_s266 = asuint((fxo_tmp_precise_s265));
        uint4 fxo_tmp_expr_s267 = asuint(fxo_tmp_ssa_s266);
        precise float4 fxo_tmp_precise_s268 = mad(asfloat(r1.xyzx), float4(0.3f, 0.3f, 0.3f, 0.0f), asfloat(uint4(fxo_tmp_expr_s267.x, fxo_tmp_expr_s267.y, fxo_tmp_expr_s267.z, fxo_tmp_expr_s267.x)));
        uint4 fxo_tmp_ssa_s269 = asuint((fxo_tmp_precise_s268));
        uint4 fxo_tmp_ssa_s270 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s271 = asuint((asfloat(uint4(fxo_shared_2_1[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s272 = asuint((asfloat(uint4(fxo_shared_2_2[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s273 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s274 = asuint((asfloat(uint4(fxo_shared_2_1[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s275 = asuint((asfloat(uint4(fxo_shared_2_2[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        precise float4 fxo_tmp_precise_s276 = (asfloat(uint4(fxo_tmp_ssa_s270.x, fxo_tmp_ssa_s270.x, fxo_tmp_ssa_s271.y, fxo_tmp_ssa_s272.z)) + asfloat(uint4(fxo_tmp_ssa_s273.x, fxo_tmp_ssa_s273.x, fxo_tmp_ssa_s274.y, fxo_tmp_ssa_s275.z)));
        uint4 fxo_tmp_ssa_s277 = asuint((fxo_tmp_precise_s276));
        uint4 fxo_tmp_expr_s278 = asuint(fxo_tmp_ssa_s277);
        uint4 fxo_tmp_expr_s279 = asuint(fxo_tmp_ssa_s269);
        precise float4 fxo_tmp_precise_s280 = mad(asfloat(uint4(fxo_tmp_expr_s278.y, fxo_tmp_expr_s278.y, fxo_tmp_expr_s278.z, fxo_tmp_expr_s278.w)), float4(0.0f, 0.1f, 0.1f, 0.1f), asfloat(uint4(fxo_tmp_expr_s279.x, fxo_tmp_expr_s279.x, fxo_tmp_expr_s279.y, fxo_tmp_expr_s279.z)));
        uint4 fxo_tmp_ssa_s281 = asuint((fxo_tmp_precise_s280));
        uint4 fxo_tmp_ssa_s282 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s283 = asuint((asfloat(uint4(fxo_shared_2_1[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s284 = asuint((asfloat(uint4(fxo_shared_2_2[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s285 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s286 = asuint((asfloat(uint4(fxo_shared_2_1[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s287 = asuint((asfloat(uint4(fxo_shared_2_2[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        precise float4 fxo_tmp_precise_s288 = (asfloat(uint4(fxo_tmp_ssa_s282.x, fxo_tmp_ssa_s283.y, fxo_tmp_ssa_s284.z, fxo_tmp_ssa_s282.x)) + asfloat(uint4(fxo_tmp_ssa_s285.x, fxo_tmp_ssa_s286.y, fxo_tmp_ssa_s287.z, fxo_tmp_ssa_s285.x)));
        uint4 fxo_tmp_ssa_s289 = asuint((fxo_tmp_precise_s288));
        uint4 fxo_tmp_expr_s290 = asuint(fxo_tmp_ssa_s289);
        uint4 fxo_tmp_expr_s291 = asuint(fxo_tmp_ssa_s281);
        precise float4 fxo_tmp_precise_s292 = mad(asfloat(uint4(fxo_tmp_expr_s290.x, fxo_tmp_expr_s290.y, fxo_tmp_expr_s290.z, fxo_tmp_expr_s290.x)), float4(0.05f, 0.05f, 0.05f, 0.0f), asfloat(uint4(fxo_tmp_expr_s291.y, fxo_tmp_expr_s291.z, fxo_tmp_expr_s291.w, fxo_tmp_expr_s291.y)));
        uint4 fxo_tmp_ssa_s293 = asuint((fxo_tmp_precise_s292));
        uint4 fxo_tmp_ssa_s294 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s295 = asuint((asfloat(uint4(fxo_shared_2_1[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s296 = asuint((asfloat(uint4(fxo_shared_2_2[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        r0.xyz = asuint(fxo_tmp_ssa_s293).xyz;
        r0.w = asuint(fxo_tmp_ssa_s281).w;
        r1.x = fxo_tmp_ssa_s294.x;
        r1.y = fxo_tmp_ssa_s295.y;
        r1.z = fxo_tmp_ssa_s296.z;
        r3.x = fxo_tmp_ssa_s285.x;
        r3.y = fxo_tmp_ssa_s286.y;
        r3.z = fxo_tmp_ssa_s287.z;
        r4.x = fxo_tmp_ssa_s273.x;
        r4.y = fxo_tmp_ssa_s274.y;
        r4.z = fxo_tmp_ssa_s275.z;
    }
    else if (BlurIntensity == 3) {
        uint4 fxo_tmp_ssa_s333 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s334 = asuint((asfloat(uint4(fxo_shared_3_1[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s335 = asuint((asfloat(uint4(fxo_shared_3_2[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s336 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s337 = asuint((asfloat(uint4(fxo_shared_3_1[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s338 = asuint((asfloat(uint4(fxo_shared_3_2[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        precise float4 fxo_tmp_precise_s339 = (asfloat(uint4(fxo_tmp_ssa_s333.x, fxo_tmp_ssa_s334.y, fxo_tmp_ssa_s335.z, fxo_tmp_ssa_s333.x)) + asfloat(uint4(fxo_tmp_ssa_s336.x, fxo_tmp_ssa_s337.y, fxo_tmp_ssa_s338.z, fxo_tmp_ssa_s336.x)));
        uint4 fxo_tmp_ssa_s340 = asuint((fxo_tmp_precise_s339));
        uint4 fxo_tmp_expr_s341 = asuint(fxo_tmp_ssa_s340);
        precise float4 fxo_tmp_precise_s342 = (asfloat(uint4(fxo_tmp_expr_s341.x, fxo_tmp_expr_s341.y, fxo_tmp_expr_s341.z, fxo_tmp_expr_s341.x)) * float4(0.2f, 0.2f, 0.2f, 0.0f));
        uint4 fxo_tmp_ssa_s343 = asuint((fxo_tmp_precise_s342));
        uint4 fxo_tmp_expr_s344 = asuint(fxo_tmp_ssa_s343);
        precise float4 fxo_tmp_precise_s345 = mad(asfloat(r1.xyzx), float4(0.25f, 0.25f, 0.25f, 0.0f), asfloat(uint4(fxo_tmp_expr_s344.x, fxo_tmp_expr_s344.y, fxo_tmp_expr_s344.z, fxo_tmp_expr_s344.x)));
        uint4 fxo_tmp_ssa_s346 = asuint((fxo_tmp_precise_s345));
        uint4 fxo_tmp_ssa_s347 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s348 = asuint((asfloat(uint4(fxo_shared_3_1[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s349 = asuint((asfloat(uint4(fxo_shared_3_2[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s350 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s351 = asuint((asfloat(uint4(fxo_shared_3_1[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s352 = asuint((asfloat(uint4(fxo_shared_3_2[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        precise float4 fxo_tmp_precise_s353 = (asfloat(uint4(fxo_tmp_ssa_s347.x, fxo_tmp_ssa_s347.x, fxo_tmp_ssa_s348.y, fxo_tmp_ssa_s349.z)) + asfloat(uint4(fxo_tmp_ssa_s350.x, fxo_tmp_ssa_s350.x, fxo_tmp_ssa_s351.y, fxo_tmp_ssa_s352.z)));
        uint4 fxo_tmp_ssa_s354 = asuint((fxo_tmp_precise_s353));
        uint4 fxo_tmp_expr_s355 = asuint(fxo_tmp_ssa_s354);
        uint4 fxo_tmp_expr_s356 = asuint(fxo_tmp_ssa_s346);
        precise float4 fxo_tmp_precise_s357 = mad(asfloat(uint4(fxo_tmp_expr_s355.y, fxo_tmp_expr_s355.y, fxo_tmp_expr_s355.z, fxo_tmp_expr_s355.w)), float4(0.0f, 0.1f, 0.1f, 0.1f), asfloat(uint4(fxo_tmp_expr_s356.x, fxo_tmp_expr_s356.x, fxo_tmp_expr_s356.y, fxo_tmp_expr_s356.z)));
        uint4 fxo_tmp_ssa_s358 = asuint((fxo_tmp_precise_s357));
        uint4 fxo_tmp_ssa_s359 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s360 = asuint((asfloat(uint4(fxo_shared_3_1[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s361 = asuint((asfloat(uint4(fxo_shared_3_2[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s362 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s363 = asuint((asfloat(uint4(fxo_shared_3_1[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s364 = asuint((asfloat(uint4(fxo_shared_3_2[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        precise float4 fxo_tmp_precise_s365 = (asfloat(uint4(fxo_tmp_ssa_s359.x, fxo_tmp_ssa_s360.y, fxo_tmp_ssa_s361.z, fxo_tmp_ssa_s359.x)) + asfloat(uint4(fxo_tmp_ssa_s362.x, fxo_tmp_ssa_s363.y, fxo_tmp_ssa_s364.z, fxo_tmp_ssa_s362.x)));
        uint4 fxo_tmp_ssa_s366 = asuint((fxo_tmp_precise_s365));
        uint4 fxo_tmp_expr_s367 = asuint(fxo_tmp_ssa_s366);
        uint4 fxo_tmp_expr_s368 = asuint(fxo_tmp_ssa_s358);
        precise float4 fxo_tmp_precise_s369 = mad(asfloat(uint4(fxo_tmp_expr_s367.x, fxo_tmp_expr_s367.y, fxo_tmp_expr_s367.z, fxo_tmp_expr_s367.x)), float4(0.05f, 0.05f, 0.05f, 0.0f), asfloat(uint4(fxo_tmp_expr_s368.y, fxo_tmp_expr_s368.z, fxo_tmp_expr_s368.w, fxo_tmp_expr_s368.y)));
        uint4 fxo_tmp_ssa_s370 = asuint((fxo_tmp_precise_s369));
        uint4 fxo_tmp_ssa_s371 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s372 = asuint((asfloat(uint4(fxo_shared_3_1[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s373 = asuint((asfloat(uint4(fxo_shared_3_2[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        r0.xyz = asuint(fxo_tmp_ssa_s370).xyz;
        r0.w = asuint(fxo_tmp_ssa_s358).w;
        r1.x = fxo_tmp_ssa_s371.x;
        r1.y = fxo_tmp_ssa_s372.y;
        r1.z = fxo_tmp_ssa_s373.z;
        r3.x = fxo_tmp_ssa_s362.x;
        r3.y = fxo_tmp_ssa_s363.y;
        r3.z = fxo_tmp_ssa_s364.z;
        r4.x = fxo_tmp_ssa_s350.x;
        r4.y = fxo_tmp_ssa_s351.y;
        r4.z = fxo_tmp_ssa_s352.z;
    }
    else {
        uint4 fxo_tmp_ssa_s414 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s415 = asuint((asfloat(uint4(fxo_shared_4_1[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s416 = asuint((asfloat(uint4(fxo_shared_4_2[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s417 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s418 = asuint((asfloat(uint4(fxo_shared_4_1[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s419 = asuint((asfloat(uint4(fxo_shared_4_2[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        precise float4 fxo_tmp_precise_s420 = (asfloat(uint4(fxo_tmp_ssa_s414.x, fxo_tmp_ssa_s415.y, fxo_tmp_ssa_s416.z, fxo_tmp_ssa_s414.x)) + asfloat(uint4(fxo_tmp_ssa_s417.x, fxo_tmp_ssa_s418.y, fxo_tmp_ssa_s419.z, fxo_tmp_ssa_s417.x)));
        uint4 fxo_tmp_ssa_s421 = asuint((fxo_tmp_precise_s420));
        uint4 fxo_tmp_expr_s422 = asuint(fxo_tmp_ssa_s421);
        precise float4 fxo_tmp_precise_s423 = (asfloat(uint4(fxo_tmp_expr_s422.x, fxo_tmp_expr_s422.y, fxo_tmp_expr_s422.z, fxo_tmp_expr_s422.x)) * float4(0.1f, 0.1f, 0.1f, 0.0f));
        uint4 fxo_tmp_ssa_s424 = asuint((fxo_tmp_precise_s423));
        uint4 fxo_tmp_expr_s425 = asuint(fxo_tmp_ssa_s424);
        precise float4 fxo_tmp_precise_s426 = mad(asfloat(r1.xyzx), float4(0.2f, 0.2f, 0.2f, 0.0f), asfloat(uint4(fxo_tmp_expr_s425.x, fxo_tmp_expr_s425.y, fxo_tmp_expr_s425.z, fxo_tmp_expr_s425.x)));
        uint4 fxo_tmp_ssa_s427 = asuint((fxo_tmp_precise_s426));
        uint4 fxo_tmp_ssa_s428 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s429 = asuint((asfloat(uint4(fxo_shared_4_1[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s430 = asuint((asfloat(uint4(fxo_shared_4_2[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s431 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s432 = asuint((asfloat(uint4(fxo_shared_4_1[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s433 = asuint((asfloat(uint4(fxo_shared_4_2[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        precise float4 fxo_tmp_precise_s434 = (asfloat(uint4(fxo_tmp_ssa_s428.x, fxo_tmp_ssa_s428.x, fxo_tmp_ssa_s429.y, fxo_tmp_ssa_s430.z)) + asfloat(uint4(fxo_tmp_ssa_s431.x, fxo_tmp_ssa_s431.x, fxo_tmp_ssa_s432.y, fxo_tmp_ssa_s433.z)));
        uint4 fxo_tmp_ssa_s435 = asuint((fxo_tmp_precise_s434));
        uint4 fxo_tmp_expr_s436 = asuint(fxo_tmp_ssa_s435);
        uint4 fxo_tmp_expr_s437 = asuint(fxo_tmp_ssa_s427);
        precise float4 fxo_tmp_precise_s438 = mad(asfloat(uint4(fxo_tmp_expr_s436.y, fxo_tmp_expr_s436.y, fxo_tmp_expr_s436.z, fxo_tmp_expr_s436.w)), float4(0.0f, 0.1f, 0.1f, 0.1f), asfloat(uint4(fxo_tmp_expr_s437.x, fxo_tmp_expr_s437.x, fxo_tmp_expr_s437.y, fxo_tmp_expr_s437.z)));
        uint4 fxo_tmp_ssa_s439 = asuint((fxo_tmp_precise_s438));
        uint4 fxo_tmp_ssa_s440 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s441 = asuint((asfloat(uint4(fxo_shared_4_1[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s442 = asuint((asfloat(uint4(fxo_shared_4_2[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s443 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s444 = asuint((asfloat(uint4(fxo_shared_4_1[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s445 = asuint((asfloat(uint4(fxo_shared_4_2[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        precise float4 fxo_tmp_precise_s446 = (asfloat(uint4(fxo_tmp_ssa_s440.x, fxo_tmp_ssa_s441.y, fxo_tmp_ssa_s442.z, fxo_tmp_ssa_s440.x)) + asfloat(uint4(fxo_tmp_ssa_s443.x, fxo_tmp_ssa_s444.y, fxo_tmp_ssa_s445.z, fxo_tmp_ssa_s443.x)));
        uint4 fxo_tmp_ssa_s447 = asuint((fxo_tmp_precise_s446));
        uint4 fxo_tmp_expr_s448 = asuint(fxo_tmp_ssa_s447);
        uint4 fxo_tmp_expr_s449 = asuint(fxo_tmp_ssa_s439);
        precise float4 fxo_tmp_precise_s450 = mad(asfloat(uint4(fxo_tmp_expr_s448.x, fxo_tmp_expr_s448.y, fxo_tmp_expr_s448.z, fxo_tmp_expr_s448.x)), float4(0.1f, 0.1f, 0.1f, 0.0f), asfloat(uint4(fxo_tmp_expr_s449.y, fxo_tmp_expr_s449.z, fxo_tmp_expr_s449.w, fxo_tmp_expr_s449.y)));
        uint4 fxo_tmp_ssa_s451 = asuint((fxo_tmp_precise_s450));
        uint4 fxo_tmp_ssa_s452 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s453 = asuint((asfloat(uint4(fxo_shared_4_1[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_tmp_ssa_s454 = asuint((asfloat(uint4(fxo_shared_4_2[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        r0.xyz = asuint(fxo_tmp_ssa_s451).xyz;
        r0.w = asuint(fxo_tmp_ssa_s439).w;
        r1.x = fxo_tmp_ssa_s452.x;
        r1.y = fxo_tmp_ssa_s453.y;
        r1.z = fxo_tmp_ssa_s454.z;
        r3.x = fxo_tmp_ssa_s443.x;
        r3.y = fxo_tmp_ssa_s444.y;
        r3.z = fxo_tmp_ssa_s445.z;
        r4.x = fxo_tmp_ssa_s431.x;
        r4.y = fxo_tmp_ssa_s432.y;
        r4.z = fxo_tmp_ssa_s433.z;
    }
    r0.w = (asint((r2.yyyy + (64u).xxxx))).w;
    if (BlurIntensity == 0) {
        uint4 fxo_ssa_1288_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_ssa_1297_0 = asuint((asfloat(uint4(fxo_shared_0_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_ssa_1306_0 = asuint((asfloat(uint4(fxo_shared_0_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        precise float4 fxo_precise_1315 = (asfloat(r1.xyzx) + asfloat(uint4(fxo_ssa_1288_0.x, fxo_ssa_1297_0.y, fxo_ssa_1306_0.z, fxo_ssa_1288_0.x)));
        uint4 fxo_ssa_1315_0 = asuint((fxo_precise_1315));
        uint4 fxo_expr_7 = asuint(fxo_ssa_1315_0);
        precise float4 fxo_precise_1322 = mad(asfloat(uint4(fxo_expr_7.x, fxo_expr_7.y, fxo_expr_7.z, fxo_expr_7.x)), float4(0.00390625f, 0.00390625f, 0.00390625f, 0.0f), asfloat(r0.xyzx));
        uint4 fxo_ssa_1322_0 = asuint((fxo_precise_1322));
        uint4 fxo_tmp_ssa_s131 = asuint(((1.0f).xxxx));
        g_outputBlurred[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(uint4(asuint(fxo_ssa_1322_0).x, asuint(fxo_ssa_1322_0).y, asuint(fxo_ssa_1322_0).z, fxo_tmp_ssa_s131.w));
        r0.xyz = asuint(fxo_ssa_1322_0).xyz;
        r0.w = fxo_tmp_ssa_s131.w;
        r1.xyz = asuint(fxo_ssa_1315_0).xyz;
        r2.x = fxo_ssa_1288_0.x;
        r2.y = fxo_ssa_1297_0.y;
        r2.z = fxo_ssa_1306_0.z;
    }
    else if (BlurIntensity == 1) {
        uint4 fxo_ssa_1288_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_ssa_1297_0 = asuint((asfloat(uint4(fxo_shared_1_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_ssa_1306_0 = asuint((asfloat(uint4(fxo_shared_1_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        precise float4 fxo_precise_1315 = (asfloat(r1.xyzx) + asfloat(uint4(fxo_ssa_1288_0.x, fxo_ssa_1297_0.y, fxo_ssa_1306_0.z, fxo_ssa_1288_0.x)));
        uint4 fxo_ssa_1315_0 = asuint((fxo_precise_1315));
        uint4 fxo_expr_7 = asuint(fxo_ssa_1315_0);
        precise float4 fxo_precise_1322 = mad(asfloat(uint4(fxo_expr_7.x, fxo_expr_7.y, fxo_expr_7.z, fxo_expr_7.x)), float4(0.0234375f, 0.0234375f, 0.0234375f, 0.0f), asfloat(r0.xyzx));
        uint4 fxo_ssa_1322_0 = asuint((fxo_precise_1322));
        uint4 fxo_tmp_ssa_s131 = asuint(((1.0f).xxxx));
        g_outputBlurred[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(uint4(asuint(fxo_ssa_1322_0).x, asuint(fxo_ssa_1322_0).y, asuint(fxo_ssa_1322_0).z, fxo_tmp_ssa_s131.w));
        r0.xyz = asuint(fxo_ssa_1322_0).xyz;
        r0.w = fxo_tmp_ssa_s131.w;
        r1.xyz = asuint(fxo_ssa_1315_0).xyz;
        r2.x = fxo_ssa_1288_0.x;
        r2.y = fxo_ssa_1297_0.y;
        r2.z = fxo_ssa_1306_0.z;
    }
    else if (BlurIntensity == 2) {
        uint4 fxo_ssa_1288_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_ssa_1297_0 = asuint((asfloat(uint4(fxo_shared_2_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_ssa_1306_0 = asuint((asfloat(uint4(fxo_shared_2_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        precise float4 fxo_precise_1315 = (asfloat(r1.xyzx) + asfloat(uint4(fxo_ssa_1288_0.x, fxo_ssa_1297_0.y, fxo_ssa_1306_0.z, fxo_ssa_1288_0.x)));
        uint4 fxo_ssa_1315_0 = asuint((fxo_precise_1315));
        uint4 fxo_expr_7 = asuint(fxo_ssa_1315_0);
        precise float4 fxo_precise_1322 = mad(asfloat(uint4(fxo_expr_7.x, fxo_expr_7.y, fxo_expr_7.z, fxo_expr_7.x)), float4(0.05f, 0.05f, 0.05f, 0.0f), asfloat(r0.xyzx));
        uint4 fxo_ssa_1322_0 = asuint((fxo_precise_1322));
        uint4 fxo_tmp_ssa_s131 = asuint(((1.0f).xxxx));
        g_outputBlurred[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(uint4(asuint(fxo_ssa_1322_0).x, asuint(fxo_ssa_1322_0).y, asuint(fxo_ssa_1322_0).z, fxo_tmp_ssa_s131.w));
        r0.xyz = asuint(fxo_ssa_1322_0).xyz;
        r0.w = fxo_tmp_ssa_s131.w;
        r1.xyz = asuint(fxo_ssa_1315_0).xyz;
        r2.x = fxo_ssa_1288_0.x;
        r2.y = fxo_ssa_1297_0.y;
        r2.z = fxo_ssa_1306_0.z;
    }
    else if (BlurIntensity == 3) {
        uint4 fxo_ssa_1288_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_ssa_1297_0 = asuint((asfloat(uint4(fxo_shared_3_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_ssa_1306_0 = asuint((asfloat(uint4(fxo_shared_3_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        precise float4 fxo_precise_1315 = (asfloat(r1.xyzx) + asfloat(uint4(fxo_ssa_1288_0.x, fxo_ssa_1297_0.y, fxo_ssa_1306_0.z, fxo_ssa_1288_0.x)));
        uint4 fxo_ssa_1315_0 = asuint((fxo_precise_1315));
        uint4 fxo_expr_7 = asuint(fxo_ssa_1315_0);
        precise float4 fxo_precise_1322 = mad(asfloat(uint4(fxo_expr_7.x, fxo_expr_7.y, fxo_expr_7.z, fxo_expr_7.x)), float4(0.025f, 0.025f, 0.025f, 0.0f), asfloat(r0.xyzx));
        uint4 fxo_ssa_1322_0 = asuint((fxo_precise_1322));
        uint4 fxo_tmp_ssa_s131 = asuint(((1.0f).xxxx));
        g_outputBlurred[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(uint4(asuint(fxo_ssa_1322_0).x, asuint(fxo_ssa_1322_0).y, asuint(fxo_ssa_1322_0).z, fxo_tmp_ssa_s131.w));
        r0.xyz = asuint(fxo_ssa_1322_0).xyz;
        r0.w = fxo_tmp_ssa_s131.w;
        r1.xyz = asuint(fxo_ssa_1315_0).xyz;
        r2.x = fxo_ssa_1288_0.x;
        r2.y = fxo_ssa_1297_0.y;
        r2.z = fxo_ssa_1306_0.z;
    }
    else {
        uint4 fxo_ssa_1288_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_ssa_1297_0 = asuint((asfloat(uint4(fxo_shared_4_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_1[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        uint4 fxo_ssa_1306_0 = asuint((asfloat(uint4(fxo_shared_4_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_2[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
        precise float4 fxo_precise_1315 = (asfloat(r1.xyzx) + asfloat(uint4(fxo_ssa_1288_0.x, fxo_ssa_1297_0.y, fxo_ssa_1306_0.z, fxo_ssa_1288_0.x)));
        uint4 fxo_ssa_1315_0 = asuint((fxo_precise_1315));
        uint4 fxo_expr_7 = asuint(fxo_ssa_1315_0);
        precise float4 fxo_precise_1322 = mad(asfloat(uint4(fxo_expr_7.x, fxo_expr_7.y, fxo_expr_7.z, fxo_expr_7.x)), float4(0.1f, 0.1f, 0.1f, 0.0f), asfloat(r0.xyzx));
        uint4 fxo_ssa_1322_0 = asuint((fxo_precise_1322));
        uint4 fxo_tmp_ssa_s131 = asuint(((1.0f).xxxx));
        g_outputBlurred[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(uint4(asuint(fxo_ssa_1322_0).x, asuint(fxo_ssa_1322_0).y, asuint(fxo_ssa_1322_0).z, fxo_tmp_ssa_s131.w));
        r0.xyz = asuint(fxo_ssa_1322_0).xyz;
        r0.w = fxo_tmp_ssa_s131.w;
        r1.xyz = asuint(fxo_ssa_1315_0).xyz;
        r2.x = fxo_ssa_1288_0.x;
        r2.y = fxo_ssa_1297_0.y;
        r2.z = fxo_ssa_1306_0.z;
    }
    return;
}

[numthreads(8, 8, 1)]
void fxo_entry3(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xyxx) >= asuint(asuint(float4(asfloat(g_inputSizeX), asfloat(g_inputSizeY), asfloat(g_outputSizeX), asfloat(g_outputSizeY)).zwzz)))) ? 0xffffffffu : 0u)));
    r0.x = (asuint(uint4(fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y)) | asuint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))).x;
    r0.y = fxo_tmp_ssa_s1.y;
    if (asuint((r0.xxxx).x) != 0u) {
        return;
    }
    r0.xy = (uint4(dispatchThreadID, 0u).xyxx << (uint4(1u, 1u, 0u, 0u) & 31u)).xy;
    uint4 fxo_ssa_51_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_59_0 = asuint((g_inputBuf.Load(asint(uint4(r0.x, r0.y, fxo_ssa_51_0.z, fxo_ssa_51_0.w)).xyz).xyzw));
    uint4 fxo_ssa_87_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_95_0 = asuint((g_inputBuf.Load(asint(uint4(((uint4(dispatchThreadID, 0u).xyxy * uint4(2u, 2u, 2u, 2u)) + uint4(0u, 1u, 1u, 0u)).z, ((uint4(dispatchThreadID, 0u).xyxy * uint4(2u, 2u, 2u, 2u)) + uint4(0u, 1u, 1u, 0u)).w, fxo_ssa_87_0.z, fxo_ssa_87_0.w)).xyz).xyzw));
    precise float4 fxo_precise_104 = (asfloat(fxo_ssa_95_0) * float4(0.07958948f, 0.07958948f, 0.07958948f, 0.07958948f));
    precise float4 fxo_precise_114 = mad(asfloat(fxo_ssa_59_0), float4(0.078799516f, 0.078799516f, 0.078799516f, 0.078799516f), fxo_precise_104);
    uint4 fxo_ssa_126_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_134_0 = asuint((g_inputBuf.Load(asint(uint4(((uint4(dispatchThreadID, 0u).xyxy * uint4(2u, 2u, 2u, 2u)) + uint4(0u, 1u, 1u, 0u)).x, ((uint4(dispatchThreadID, 0u).xyxy * uint4(2u, 2u, 2u, 2u)) + uint4(0u, 1u, 1u, 0u)).y, fxo_ssa_126_0.z, fxo_ssa_126_0.w)).xyz).xyzw));
    precise float4 fxo_precise_143 = mad(asfloat(fxo_ssa_134_0), float4(0.078799516f, 0.078799516f, 0.078799516f, 0.078799516f), fxo_precise_114);
    uint4 fxo_ssa_169_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_177_0 = asuint((g_inputBuf.Load(asint(uint4(((uint4(dispatchThreadID, 0u).xyxx * uint4(2u, 2u, 0u, 0u)) + uint4(1u, 1u, 0u, 0u)).x, ((uint4(dispatchThreadID, 0u).xyxx * uint4(2u, 2u, 0u, 0u)) + uint4(1u, 1u, 0u, 0u)).y, fxo_ssa_169_0.z, fxo_ssa_169_0.w)).xyz).xyzw));
    precise float4 fxo_precise_186 = mad(asfloat(fxo_ssa_177_0), float4(0.077243045f, 0.077243045f, 0.077243045f, 0.077243045f), fxo_precise_143);
    precise float4 fxo_precise_198 = (fxo_precise_186 * float4(3.1803424f, 3.1803424f, 3.1803424f, 3.1803424f));
    g_downsampledOutputTexture[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(asuint(fxo_precise_198).xyzw.xyzw);
    r0.xyzw = asuint(fxo_precise_198).xyzw;
    r1.xyzw = fxo_ssa_177_0.xyzw;
    r2.xyzw = asuint(fxo_precise_104).xyzw;
    return;
}

[numthreads(8, 8, 1)]
void fxo_entry4(uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool UseCircleRadialBlur)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xyxx) >= asuint(asuint(float4(asfloat(g_inputSizeX), asfloat(g_inputSizeY), asfloat(g_outputSizeX), asfloat(g_outputSizeY)).xyxx)))) ? 0xffffffffu : 0u)));
    r0.x = (asuint(uint4(fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y)) | asuint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))).x;
    r0.y = fxo_tmp_ssa_s1.y;
    if (asuint((r0.xxxx).x) != 0u) {
        return;
    }
    uint4 fxo_tmp_ssa_s2 = uint4(dispatchThreadID, 0u).xyxx;
    uint4 fxo_tmp_ssa_s3 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_tmp_ssa_s4 = asuint((g_inputBuf.Load(asint(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.w)).xyz).xyzw));
    uint4 fxo_tmp_ssa_s5 = asuint((float4(uint4(dispatchThreadID, 0u).xyxx)));
    uint4 fxo_tmp_ssa_s6 = asuint((float4(asuint(float4(asfloat(g_inputSizeX), asfloat(g_inputSizeY), asfloat(g_outputSizeX), asfloat(g_outputSizeY)).xxxy))));
    precise float4 fxo_tmp_precise_s7 = (asfloat(uint4(fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.y, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x)) / asfloat(uint4(fxo_tmp_ssa_s6.z, fxo_tmp_ssa_s6.w, fxo_tmp_ssa_s6.z, fxo_tmp_ssa_s6.z)));
    uint4 fxo_tmp_ssa_s8 = asuint((fxo_tmp_precise_s7));
    if (UseCircleRadialBlur == true) {
        precise float4 fxo_tmp_precise_s9 = (asfloat(uint4(asuint(fxo_tmp_ssa_s8).y, asuint(fxo_tmp_ssa_s8).y, asuint(fxo_tmp_ssa_s8).y, asuint(fxo_tmp_ssa_s8).x)) + (-float4(g_center.x, g_center.y, g_center.z, g_center.w).yyyx));
        uint4 fxo_tmp_ssa_s10 = asuint((fxo_tmp_precise_s9));
        uint fxo_expr_0 = asuint(fxo_tmp_ssa_s10).w;
        uint fxo_expr_1 = asuint(fxo_tmp_ssa_s10).z;
        uint4 fxo_ssa_92_0 = asuint((min(abs(asfloat(uint4(fxo_expr_0, fxo_expr_0, fxo_expr_0, fxo_expr_0))), abs(asfloat(uint4(fxo_expr_1, fxo_expr_1, fxo_expr_1, fxo_expr_1))))));
        uint fxo_expr_2 = asuint(fxo_tmp_ssa_s10).w;
        uint fxo_expr_3 = asuint(fxo_tmp_ssa_s10).z;
        uint4 fxo_ssa_101_0 = asuint((((abs(asfloat(uint4(fxo_expr_2, fxo_expr_2, fxo_expr_2, fxo_expr_2))) >= abs(asfloat(uint4(fxo_expr_3, fxo_expr_3, fxo_expr_3, fxo_expr_3))) || isnan(abs(asfloat(uint4(fxo_expr_3, fxo_expr_3, fxo_expr_3, fxo_expr_3))))) ? abs(asfloat(uint4(fxo_expr_2, fxo_expr_2, fxo_expr_2, fxo_expr_2))) : abs(asfloat(uint4(fxo_expr_3, fxo_expr_3, fxo_expr_3, fxo_expr_3))))));
        precise float4 fxo_precise_110 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(uint4(fxo_ssa_101_0.y, fxo_ssa_101_0.y, fxo_ssa_101_0.y, fxo_ssa_101_0.y)));
        uint4 fxo_ssa_110_0 = asuint((fxo_precise_110));
        uint fxo_expr_4 = asuint(fxo_ssa_110_0).y;
        precise float4 fxo_precise_120 = (asfloat(uint4(fxo_expr_4, fxo_expr_4, fxo_expr_4, fxo_expr_4)) * asfloat(uint4(fxo_ssa_92_0.x, fxo_ssa_92_0.x, fxo_ssa_92_0.x, fxo_ssa_92_0.x)));
        uint4 fxo_ssa_120_0 = asuint((fxo_precise_120));
        uint4 fxo_expr_5 = asuint(fxo_ssa_120_0);
        uint4 fxo_expr_6 = uint4(fxo_expr_5.x, fxo_expr_5.x, fxo_expr_5.x, fxo_expr_5.x);
        precise float4 fxo_precise_127 = (asfloat(fxo_expr_6) * asfloat(fxo_expr_6));
        uint4 fxo_ssa_127_0 = asuint((fxo_precise_127));
        uint fxo_expr_7 = asuint(fxo_ssa_127_0).y;
        precise float4 fxo_precise_134 = mad(asfloat(uint4(fxo_expr_7, fxo_expr_7, fxo_expr_7, fxo_expr_7)), (0.0208351f).xxxx, (-0.085133f).xxxx);
        uint4 fxo_ssa_134_0 = asuint((fxo_precise_134));
        uint fxo_expr_8 = asuint(fxo_ssa_127_0).y;
        uint fxo_expr_9 = asuint(fxo_ssa_134_0).z;
        precise float4 fxo_precise_143 = mad(asfloat(uint4(fxo_expr_8, fxo_expr_8, fxo_expr_8, fxo_expr_8)), asfloat(uint4(fxo_expr_9, fxo_expr_9, fxo_expr_9, fxo_expr_9)), (0.180141f).xxxx);
        uint4 fxo_ssa_143_0 = asuint((fxo_precise_143));
        precise float4 fxo_precise_152 = mad(asfloat(uint4(asuint(fxo_ssa_127_0).y, asuint(fxo_ssa_127_0).y, asuint(fxo_ssa_127_0).y, asuint(fxo_ssa_127_0).y)), asfloat(uint4(asuint(fxo_ssa_143_0).z, asuint(fxo_ssa_143_0).z, asuint(fxo_ssa_143_0).z, asuint(fxo_ssa_143_0).z)), (-0.3302995f).xxxx);
        uint4 fxo_ssa_152_0 = asuint((fxo_precise_152));
        precise float4 fxo_precise_161 = mad(asfloat(uint4(asuint(fxo_ssa_127_0).y, asuint(fxo_ssa_127_0).y, asuint(fxo_ssa_127_0).y, asuint(fxo_ssa_127_0).y)), asfloat(uint4(asuint(fxo_ssa_152_0).z, asuint(fxo_ssa_152_0).z, asuint(fxo_ssa_152_0).z, asuint(fxo_ssa_152_0).z)), (0.999866f).xxxx);
        uint4 fxo_ssa_161_0 = asuint((fxo_precise_161));
        precise float4 fxo_precise_170 = (asfloat(uint4(asuint(fxo_ssa_161_0).y, asuint(fxo_ssa_161_0).y, asuint(fxo_ssa_161_0).y, asuint(fxo_ssa_161_0).y)) * asfloat(uint4(asuint(fxo_ssa_120_0).x, asuint(fxo_ssa_120_0).x, asuint(fxo_ssa_120_0).x, asuint(fxo_ssa_120_0).x)));
        uint4 fxo_ssa_170_0 = asuint((fxo_precise_170));
        uint4 fxo_tmp_expr_s36 = asuint(fxo_tmp_ssa_s10);
        uint4 fxo_tmp_ssa_s37 = asuint((asfloat(((abs(asfloat(uint4(fxo_tmp_expr_s36.w, fxo_tmp_expr_s36.w, fxo_tmp_expr_s36.w, fxo_tmp_expr_s36.w))) < abs(asfloat(uint4(fxo_tmp_expr_s36.z, fxo_tmp_expr_s36.z, fxo_tmp_expr_s36.z, fxo_tmp_expr_s36.z))))) ? 0xffffffffu : 0u)));
        precise float4 fxo_precise_186 = mad(asfloat(uint4(asuint(fxo_ssa_170_0).z, asuint(fxo_ssa_170_0).z, asuint(fxo_ssa_170_0).z, asuint(fxo_ssa_170_0).z)), (-2.0f).xxxx, (1.5707964f).xxxx);
        uint4 fxo_ssa_186_0 = asuint((fxo_precise_186));
        r0.xyzw = fxo_tmp_ssa_s4.xyzw;
        r1.xy = asuint(fxo_tmp_ssa_s8).xy;
        r1.zw = asuint(fxo_tmp_ssa_s10).zw;
        r2.x = asuint(fxo_ssa_120_0).x;
        r2.y = asuint(fxo_ssa_161_0).y;
        r2.z = asuint(fxo_ssa_186_0).z;
        r2.w = fxo_tmp_ssa_s37.w;
        r2.z = ((r2.wwww & r2.zzzz)).z;
        precise float4 fxo_tmp_precise_s40 = mad(asfloat(r2.xxxx), asfloat(r2.yyyy), asfloat(r2.zzzz));
        uint4 fxo_tmp_ssa_s41 = asuint((fxo_tmp_precise_s40));
        r2.x = asuint(fxo_tmp_ssa_s41).x;
        r2.y = asuint(asfloat(((asfloat(r1.wwww) < (-asfloat(r1.wwww)))) ? 0xffffffffu : 0u)).y;
        r2.y = ((r2.yyyy & (3226013659u).xxxx)).y;
        precise float4 fxo_tmp_precise_s42 = (asfloat(r2.yyyy) + asfloat(r2.xxxx));
        uint4 fxo_tmp_ssa_s43 = asuint((fxo_tmp_precise_s42));
        uint4 fxo_tmp_ssa_s44 = asuint((min(asfloat(r1.wwww), asfloat(r1.zzzz))));
        uint4 fxo_tmp_ssa_s45 = asuint((max(asfloat(r1.wwww), asfloat(r1.zzzz))));
        uint4 fxo_tmp_expr_s46 = uint4(fxo_tmp_ssa_s44.y, fxo_tmp_ssa_s44.y, fxo_tmp_ssa_s44.y, fxo_tmp_ssa_s44.y);
        uint4 fxo_tmp_expr_s47 = uint4(fxo_tmp_ssa_s45.z, fxo_tmp_ssa_s45.z, fxo_tmp_ssa_s45.z, fxo_tmp_ssa_s45.z);
        r1.z = asuint(asfloat(((asfloat(fxo_tmp_expr_s47) >= (-asfloat(fxo_tmp_expr_s47)))) ? 0xffffffffu : 0u)).z;
        r1.w = asuint(asfloat(((asfloat(fxo_tmp_expr_s46) < (-asfloat(fxo_tmp_expr_s46)))) ? 0xffffffffu : 0u)).w;
        r2.x = asuint(fxo_tmp_ssa_s43).x;
        r2.y = fxo_tmp_ssa_s44.y;
        r1.z = ((r1.zzzz & r1.wwww)).z;
        precise float4 fxo_tmp_precise_s48 = ((-asfloat(uint4(r1.x, r1.y, r1.x, r1.x))) + float4(g_center.x, g_center.y, g_center.z, g_center.w).xyxx);
        uint4 fxo_tmp_ssa_s49 = asuint((fxo_tmp_precise_s48));
        uint4 fxo_tmp_expr_s50 = asuint(fxo_tmp_ssa_s49);
        uint4 fxo_tmp_expr_s51 = uint4(fxo_tmp_expr_s50.x, fxo_tmp_expr_s50.y, fxo_tmp_expr_s50.x, fxo_tmp_expr_s50.x);
        float4 fxo_tmp_expr_s52 = asfloat(fxo_tmp_expr_s51);
        float4 fxo_tmp_expr_s53 = dot(fxo_tmp_expr_s52.xy, fxo_tmp_expr_s52.xy).xxxx;
        uint4 fxo_tmp_ssa_s54 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_expr_s53).x, asuint(fxo_tmp_expr_s53).x, asuint(fxo_tmp_expr_s53).x, asuint(fxo_tmp_expr_s53).x)))));
        precise float4 fxo_expr_17 = (asuint(asfloat(r1.zzzz)) != 0u ? (-asfloat(r2.xxxx)) : asfloat(r2.xxxx));
        precise float4 fxo_precise_301 = (asfloat(uint4(asuint(fxo_expr_17).z, asuint(fxo_expr_17).z, asuint(fxo_expr_17).z, asuint(fxo_expr_17).z)) + float4(0.01f, 0.02f, 0.03f, 0.04f));
        precise float4 fxo_precise_318 = saturate(mad(asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)), asfloat(uint4(asuint((cos(asfloat(asuint(fxo_precise_301).xyzw.xxxx)))).x, asuint((cos(asfloat(asuint(fxo_precise_301).xyzw.xxxx)))).x, asuint((cos(asfloat(asuint(fxo_precise_301).xyzw.xxxx)))).x, asuint((cos(asfloat(asuint(fxo_precise_301).xyzw.xxxx)))).x)), float4(g_center.x, g_center.y, g_center.z, g_center.w).xxxx));
        uint4 fxo_ssa_318_0 = asuint((fxo_precise_318));
        precise float4 fxo_precise_328 = saturate(mad(asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)), asfloat(uint4(asuint((sin(asfloat(asuint(fxo_precise_301).xyzw.xxxx)))).x, asuint((sin(asfloat(asuint(fxo_precise_301).xyzw.xxxx)))).x, asuint((sin(asfloat(asuint(fxo_precise_301).xyzw.xxxx)))).x, asuint((sin(asfloat(asuint(fxo_precise_301).xyzw.xxxx)))).x)), float4(g_center.x, g_center.y, g_center.z, g_center.w).yyyy));
        uint4 fxo_ssa_328_0 = asuint((fxo_precise_328));
        uint4 fxo_ssa_338_0 = asuint((tex2Dlod(g_inputBufSampler, float4(asfloat(uint4(asuint(fxo_ssa_318_0).x, asuint(fxo_ssa_328_0).y, asuint(fxo_ssa_318_0).x, asuint(fxo_ssa_318_0).x)).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        precise float4 fxo_precise_351 = (asfloat(r0) + asfloat(fxo_ssa_338_0));
        precise float4 fxo_precise_365 = saturate(mad(asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)), asfloat(uint4(asuint((cos(asfloat(uint4(asuint(fxo_precise_301).y, asuint(fxo_precise_301).y, asuint(fxo_precise_301).y, asuint(fxo_precise_301).y))))).x, asuint((cos(asfloat(uint4(asuint(fxo_precise_301).y, asuint(fxo_precise_301).y, asuint(fxo_precise_301).y, asuint(fxo_precise_301).y))))).x, asuint((cos(asfloat(uint4(asuint(fxo_precise_301).y, asuint(fxo_precise_301).y, asuint(fxo_precise_301).y, asuint(fxo_precise_301).y))))).x, asuint((cos(asfloat(uint4(asuint(fxo_precise_301).y, asuint(fxo_precise_301).y, asuint(fxo_precise_301).y, asuint(fxo_precise_301).y))))).x)), float4(g_center.x, g_center.y, g_center.z, g_center.w).xxxx));
        uint4 fxo_ssa_365_0 = asuint((fxo_precise_365));
        precise float4 fxo_precise_375 = saturate(mad(asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)), asfloat(uint4(asuint((sin(asfloat(uint4(asuint(fxo_precise_301).y, asuint(fxo_precise_301).y, asuint(fxo_precise_301).y, asuint(fxo_precise_301).y))))).x, asuint((sin(asfloat(uint4(asuint(fxo_precise_301).y, asuint(fxo_precise_301).y, asuint(fxo_precise_301).y, asuint(fxo_precise_301).y))))).x, asuint((sin(asfloat(uint4(asuint(fxo_precise_301).y, asuint(fxo_precise_301).y, asuint(fxo_precise_301).y, asuint(fxo_precise_301).y))))).x, asuint((sin(asfloat(uint4(asuint(fxo_precise_301).y, asuint(fxo_precise_301).y, asuint(fxo_precise_301).y, asuint(fxo_precise_301).y))))).x)), float4(g_center.x, g_center.y, g_center.z, g_center.w).yyyy));
        uint4 fxo_ssa_375_0 = asuint((fxo_precise_375));
        uint4 fxo_ssa_385_0 = asuint((tex2Dlod(g_inputBufSampler, float4(asfloat(uint4(asuint(fxo_ssa_365_0).x, asuint(fxo_ssa_375_0).y, asuint(fxo_ssa_365_0).x, asuint(fxo_ssa_365_0).x)).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        precise float4 fxo_precise_398 = (fxo_precise_351 + asfloat(fxo_ssa_385_0));
        precise float4 fxo_precise_412 = saturate(mad(asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)), asfloat(uint4(asuint((cos(asfloat(uint4(asuint(fxo_precise_301).z, asuint(fxo_precise_301).z, asuint(fxo_precise_301).z, asuint(fxo_precise_301).z))))).x, asuint((cos(asfloat(uint4(asuint(fxo_precise_301).z, asuint(fxo_precise_301).z, asuint(fxo_precise_301).z, asuint(fxo_precise_301).z))))).x, asuint((cos(asfloat(uint4(asuint(fxo_precise_301).z, asuint(fxo_precise_301).z, asuint(fxo_precise_301).z, asuint(fxo_precise_301).z))))).x, asuint((cos(asfloat(uint4(asuint(fxo_precise_301).z, asuint(fxo_precise_301).z, asuint(fxo_precise_301).z, asuint(fxo_precise_301).z))))).x)), float4(g_center.x, g_center.y, g_center.z, g_center.w).xxxx));
        uint4 fxo_ssa_412_0 = asuint((fxo_precise_412));
        precise float4 fxo_precise_422 = saturate(mad(asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)), asfloat(uint4(asuint((sin(asfloat(uint4(asuint(fxo_precise_301).z, asuint(fxo_precise_301).z, asuint(fxo_precise_301).z, asuint(fxo_precise_301).z))))).x, asuint((sin(asfloat(uint4(asuint(fxo_precise_301).z, asuint(fxo_precise_301).z, asuint(fxo_precise_301).z, asuint(fxo_precise_301).z))))).x, asuint((sin(asfloat(uint4(asuint(fxo_precise_301).z, asuint(fxo_precise_301).z, asuint(fxo_precise_301).z, asuint(fxo_precise_301).z))))).x, asuint((sin(asfloat(uint4(asuint(fxo_precise_301).z, asuint(fxo_precise_301).z, asuint(fxo_precise_301).z, asuint(fxo_precise_301).z))))).x)), float4(g_center.x, g_center.y, g_center.z, g_center.w).yyyy));
        uint4 fxo_ssa_422_0 = asuint((fxo_precise_422));
        uint4 fxo_ssa_432_0 = asuint((tex2Dlod(g_inputBufSampler, float4(asfloat(uint4(asuint(fxo_ssa_412_0).x, asuint(fxo_ssa_422_0).y, asuint(fxo_ssa_412_0).x, asuint(fxo_ssa_412_0).x)).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        precise float4 fxo_precise_445 = (fxo_precise_398 + asfloat(fxo_ssa_432_0));
        precise float4 fxo_precise_459 = saturate(mad(asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)), asfloat(uint4(asuint((cos(asfloat(uint4(asuint(fxo_precise_301).w, asuint(fxo_precise_301).w, asuint(fxo_precise_301).w, asuint(fxo_precise_301).w))))).x, asuint((cos(asfloat(uint4(asuint(fxo_precise_301).w, asuint(fxo_precise_301).w, asuint(fxo_precise_301).w, asuint(fxo_precise_301).w))))).x, asuint((cos(asfloat(uint4(asuint(fxo_precise_301).w, asuint(fxo_precise_301).w, asuint(fxo_precise_301).w, asuint(fxo_precise_301).w))))).x, asuint((cos(asfloat(uint4(asuint(fxo_precise_301).w, asuint(fxo_precise_301).w, asuint(fxo_precise_301).w, asuint(fxo_precise_301).w))))).x)), float4(g_center.x, g_center.y, g_center.z, g_center.w).xxxx));
        uint4 fxo_ssa_459_0 = asuint((fxo_precise_459));
        precise float4 fxo_precise_469 = saturate(mad(asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)), asfloat(uint4(asuint((sin(asfloat(uint4(asuint(fxo_precise_301).w, asuint(fxo_precise_301).w, asuint(fxo_precise_301).w, asuint(fxo_precise_301).w))))).x, asuint((sin(asfloat(uint4(asuint(fxo_precise_301).w, asuint(fxo_precise_301).w, asuint(fxo_precise_301).w, asuint(fxo_precise_301).w))))).x, asuint((sin(asfloat(uint4(asuint(fxo_precise_301).w, asuint(fxo_precise_301).w, asuint(fxo_precise_301).w, asuint(fxo_precise_301).w))))).x, asuint((sin(asfloat(uint4(asuint(fxo_precise_301).w, asuint(fxo_precise_301).w, asuint(fxo_precise_301).w, asuint(fxo_precise_301).w))))).x)), float4(g_center.x, g_center.y, g_center.z, g_center.w).yyyy));
        uint4 fxo_ssa_469_0 = asuint((fxo_precise_469));
        uint4 fxo_ssa_479_0 = asuint((tex2Dlod(g_inputBufSampler, float4(asfloat(uint4(asuint(fxo_ssa_459_0).x, asuint(fxo_ssa_469_0).y, asuint(fxo_ssa_459_0).x, asuint(fxo_ssa_459_0).x)).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        precise float4 fxo_precise_492 = (fxo_precise_445 + asfloat(fxo_ssa_479_0));
        precise float4 fxo_expr_18 = (asuint(asfloat(r1.zzzz)) != 0u ? (-asfloat(r2.xxxx)) : asfloat(r2.xxxx));
        precise float4 fxo_precise_499 = (asfloat(uint4(asuint(fxo_expr_18).z, asuint(fxo_expr_18).z, asuint(fxo_expr_18).z, asuint(fxo_expr_18).z)) + float4(0.049999997f, 0.06f, 0.07f, 0.08f));
        precise float4 fxo_precise_516 = saturate(mad(asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)), asfloat(uint4(asuint((cos(asfloat(asuint(fxo_precise_499).xyzw.xxxx)))).x, asuint((cos(asfloat(asuint(fxo_precise_499).xyzw.xxxx)))).x, asuint((cos(asfloat(asuint(fxo_precise_499).xyzw.xxxx)))).x, asuint((cos(asfloat(asuint(fxo_precise_499).xyzw.xxxx)))).x)), float4(g_center.x, g_center.y, g_center.z, g_center.w).xxxx));
        uint4 fxo_ssa_516_0 = asuint((fxo_precise_516));
        precise float4 fxo_precise_526 = saturate(mad(asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)), asfloat(uint4(asuint((sin(asfloat(asuint(fxo_precise_499).xyzw.xxxx)))).x, asuint((sin(asfloat(asuint(fxo_precise_499).xyzw.xxxx)))).x, asuint((sin(asfloat(asuint(fxo_precise_499).xyzw.xxxx)))).x, asuint((sin(asfloat(asuint(fxo_precise_499).xyzw.xxxx)))).x)), float4(g_center.x, g_center.y, g_center.z, g_center.w).yyyy));
        uint4 fxo_ssa_526_0 = asuint((fxo_precise_526));
        uint4 fxo_ssa_536_0 = asuint((tex2Dlod(g_inputBufSampler, float4(asfloat(uint4(asuint(fxo_ssa_516_0).x, asuint(fxo_ssa_526_0).y, asuint(fxo_ssa_516_0).x, asuint(fxo_ssa_516_0).x)).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        precise float4 fxo_precise_549 = (fxo_precise_492 + asfloat(fxo_ssa_536_0));
        precise float4 fxo_precise_563 = saturate(mad(asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)), asfloat(uint4(asuint((cos(asfloat(uint4(asuint(fxo_precise_499).y, asuint(fxo_precise_499).y, asuint(fxo_precise_499).y, asuint(fxo_precise_499).y))))).x, asuint((cos(asfloat(uint4(asuint(fxo_precise_499).y, asuint(fxo_precise_499).y, asuint(fxo_precise_499).y, asuint(fxo_precise_499).y))))).x, asuint((cos(asfloat(uint4(asuint(fxo_precise_499).y, asuint(fxo_precise_499).y, asuint(fxo_precise_499).y, asuint(fxo_precise_499).y))))).x, asuint((cos(asfloat(uint4(asuint(fxo_precise_499).y, asuint(fxo_precise_499).y, asuint(fxo_precise_499).y, asuint(fxo_precise_499).y))))).x)), float4(g_center.x, g_center.y, g_center.z, g_center.w).xxxx));
        uint4 fxo_ssa_563_0 = asuint((fxo_precise_563));
        precise float4 fxo_precise_573 = saturate(mad(asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)), asfloat(uint4(asuint((sin(asfloat(uint4(asuint(fxo_precise_499).y, asuint(fxo_precise_499).y, asuint(fxo_precise_499).y, asuint(fxo_precise_499).y))))).x, asuint((sin(asfloat(uint4(asuint(fxo_precise_499).y, asuint(fxo_precise_499).y, asuint(fxo_precise_499).y, asuint(fxo_precise_499).y))))).x, asuint((sin(asfloat(uint4(asuint(fxo_precise_499).y, asuint(fxo_precise_499).y, asuint(fxo_precise_499).y, asuint(fxo_precise_499).y))))).x, asuint((sin(asfloat(uint4(asuint(fxo_precise_499).y, asuint(fxo_precise_499).y, asuint(fxo_precise_499).y, asuint(fxo_precise_499).y))))).x)), float4(g_center.x, g_center.y, g_center.z, g_center.w).yyyy));
        uint4 fxo_ssa_573_0 = asuint((fxo_precise_573));
        uint4 fxo_ssa_583_0 = asuint((tex2Dlod(g_inputBufSampler, float4(asfloat(uint4(asuint(fxo_ssa_563_0).x, asuint(fxo_ssa_573_0).y, asuint(fxo_ssa_563_0).x, asuint(fxo_ssa_563_0).x)).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        precise float4 fxo_precise_596 = (fxo_precise_549 + asfloat(fxo_ssa_583_0));
        precise float4 fxo_precise_610 = saturate(mad(asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)), asfloat(uint4(asuint((cos(asfloat(uint4(asuint(fxo_precise_499).z, asuint(fxo_precise_499).z, asuint(fxo_precise_499).z, asuint(fxo_precise_499).z))))).x, asuint((cos(asfloat(uint4(asuint(fxo_precise_499).z, asuint(fxo_precise_499).z, asuint(fxo_precise_499).z, asuint(fxo_precise_499).z))))).x, asuint((cos(asfloat(uint4(asuint(fxo_precise_499).z, asuint(fxo_precise_499).z, asuint(fxo_precise_499).z, asuint(fxo_precise_499).z))))).x, asuint((cos(asfloat(uint4(asuint(fxo_precise_499).z, asuint(fxo_precise_499).z, asuint(fxo_precise_499).z, asuint(fxo_precise_499).z))))).x)), float4(g_center.x, g_center.y, g_center.z, g_center.w).xxxx));
        uint4 fxo_ssa_610_0 = asuint((fxo_precise_610));
        precise float4 fxo_precise_620 = saturate(mad(asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)), asfloat(uint4(asuint((sin(asfloat(uint4(asuint(fxo_precise_499).z, asuint(fxo_precise_499).z, asuint(fxo_precise_499).z, asuint(fxo_precise_499).z))))).x, asuint((sin(asfloat(uint4(asuint(fxo_precise_499).z, asuint(fxo_precise_499).z, asuint(fxo_precise_499).z, asuint(fxo_precise_499).z))))).x, asuint((sin(asfloat(uint4(asuint(fxo_precise_499).z, asuint(fxo_precise_499).z, asuint(fxo_precise_499).z, asuint(fxo_precise_499).z))))).x, asuint((sin(asfloat(uint4(asuint(fxo_precise_499).z, asuint(fxo_precise_499).z, asuint(fxo_precise_499).z, asuint(fxo_precise_499).z))))).x)), float4(g_center.x, g_center.y, g_center.z, g_center.w).yyyy));
        uint4 fxo_ssa_620_0 = asuint((fxo_precise_620));
        uint4 fxo_ssa_630_0 = asuint((tex2Dlod(g_inputBufSampler, float4(asfloat(uint4(asuint(fxo_ssa_610_0).x, asuint(fxo_ssa_620_0).y, asuint(fxo_ssa_610_0).x, asuint(fxo_ssa_610_0).x)).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        precise float4 fxo_precise_643 = (fxo_precise_596 + asfloat(fxo_ssa_630_0));
        precise float4 fxo_precise_657 = saturate(mad(asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)), asfloat(uint4(asuint((cos(asfloat(uint4(asuint(fxo_precise_499).w, asuint(fxo_precise_499).w, asuint(fxo_precise_499).w, asuint(fxo_precise_499).w))))).x, asuint((cos(asfloat(uint4(asuint(fxo_precise_499).w, asuint(fxo_precise_499).w, asuint(fxo_precise_499).w, asuint(fxo_precise_499).w))))).x, asuint((cos(asfloat(uint4(asuint(fxo_precise_499).w, asuint(fxo_precise_499).w, asuint(fxo_precise_499).w, asuint(fxo_precise_499).w))))).x, asuint((cos(asfloat(uint4(asuint(fxo_precise_499).w, asuint(fxo_precise_499).w, asuint(fxo_precise_499).w, asuint(fxo_precise_499).w))))).x)), float4(g_center.x, g_center.y, g_center.z, g_center.w).xxxx));
        uint4 fxo_ssa_657_0 = asuint((fxo_precise_657));
        precise float4 fxo_precise_667 = saturate(mad(asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)), asfloat(uint4(asuint((sin(asfloat(uint4(asuint(fxo_precise_499).w, asuint(fxo_precise_499).w, asuint(fxo_precise_499).w, asuint(fxo_precise_499).w))))).x, asuint((sin(asfloat(uint4(asuint(fxo_precise_499).w, asuint(fxo_precise_499).w, asuint(fxo_precise_499).w, asuint(fxo_precise_499).w))))).x, asuint((sin(asfloat(uint4(asuint(fxo_precise_499).w, asuint(fxo_precise_499).w, asuint(fxo_precise_499).w, asuint(fxo_precise_499).w))))).x, asuint((sin(asfloat(uint4(asuint(fxo_precise_499).w, asuint(fxo_precise_499).w, asuint(fxo_precise_499).w, asuint(fxo_precise_499).w))))).x)), float4(g_center.x, g_center.y, g_center.z, g_center.w).yyyy));
        uint4 fxo_ssa_667_0 = asuint((fxo_precise_667));
        uint4 fxo_ssa_677_0 = asuint((tex2Dlod(g_inputBufSampler, float4(asfloat(uint4(asuint(fxo_ssa_657_0).x, asuint(fxo_ssa_667_0).y, asuint(fxo_ssa_657_0).x, asuint(fxo_ssa_657_0).x)).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        precise float4 fxo_precise_690 = (fxo_precise_643 + asfloat(fxo_ssa_677_0));
        precise float4 fxo_expr_19 = (asuint(asfloat(r1.zzzz)) != 0u ? (-asfloat(r2.xxxx)) : asfloat(r2.xxxx));
        precise float4 fxo_precise_697 = (asfloat(uint4(asuint(fxo_expr_19).z, asuint(fxo_expr_19).z, asuint(fxo_expr_19).z, asuint(fxo_expr_19).z)) + float4(0.0f, 0.089999996f, 0.099999994f, 0.0f));
        uint4 fxo_ssa_697_0 = asuint((fxo_precise_697));
        precise float4 fxo_precise_714 = saturate(mad(asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)), asfloat(uint4(asuint((cos(asfloat(uint4(asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y))))).x, asuint((cos(asfloat(uint4(asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y))))).x, asuint((cos(asfloat(uint4(asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y))))).x, asuint((cos(asfloat(uint4(asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y))))).x)), float4(g_center.x, g_center.y, g_center.z, g_center.w).xxxx));
        uint4 fxo_ssa_714_0 = asuint((fxo_precise_714));
        precise float4 fxo_precise_724 = saturate(mad(asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)), asfloat(uint4(asuint((sin(asfloat(uint4(asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y))))).x, asuint((sin(asfloat(uint4(asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y))))).x, asuint((sin(asfloat(uint4(asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y))))).x, asuint((sin(asfloat(uint4(asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).y))))).x)), float4(g_center.x, g_center.y, g_center.z, g_center.w).yyyy));
        uint4 fxo_ssa_724_0 = asuint((fxo_precise_724));
        uint4 fxo_ssa_734_0 = asuint((tex2Dlod(g_inputBufSampler, float4(asfloat(uint4(asuint(fxo_ssa_714_0).x, asuint(fxo_ssa_724_0).y, asuint(fxo_ssa_714_0).x, asuint(fxo_ssa_714_0).x)).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        precise float4 fxo_precise_747 = (fxo_precise_690 + asfloat(fxo_ssa_734_0));
        precise float4 fxo_precise_761 = saturate(mad(asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)), asfloat(uint4(asuint((cos(asfloat(uint4(asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z))))).x, asuint((cos(asfloat(uint4(asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z))))).x, asuint((cos(asfloat(uint4(asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z))))).x, asuint((cos(asfloat(uint4(asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z))))).x)), float4(g_center.x, g_center.y, g_center.z, g_center.w).xxxx));
        uint4 fxo_ssa_761_0 = asuint((fxo_precise_761));
        precise float4 fxo_precise_771 = saturate(mad(asfloat(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)), asfloat(uint4(asuint((sin(asfloat(uint4(asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z))))).x, asuint((sin(asfloat(uint4(asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z))))).x, asuint((sin(asfloat(uint4(asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z))))).x, asuint((sin(asfloat(uint4(asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z))))).x)), float4(g_center.x, g_center.y, g_center.z, g_center.w).yyyy));
        uint4 fxo_ssa_771_0 = asuint((fxo_precise_771));
        uint4 fxo_ssa_781_0 = asuint((tex2Dlod(g_inputBufSampler, float4(asfloat(uint4(asuint(fxo_ssa_761_0).x, asuint(fxo_ssa_771_0).y, asuint(fxo_ssa_761_0).x, asuint(fxo_ssa_761_0).x)).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        precise float4 fxo_precise_794 = (fxo_precise_747 + asfloat(fxo_ssa_781_0));
        precise float4 fxo_precise_801 = (fxo_precise_794 * float4(0.09090909f, 0.09090909f, 0.09090909f, 0.09090909f));
        g_outputBlurred[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(asuint(fxo_precise_801).xyzw.xyzw);
        r0.xyzw = asuint(fxo_precise_801).xyzw;
        r1.xyzw = fxo_ssa_781_0.xyzw;
        r2.x = asuint((sin(asfloat(uint4(asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z, asuint(fxo_ssa_697_0).z))))).x;
        r2.yzw = fxo_ssa_734_0.yzw;
        r3.x = asuint(fxo_ssa_761_0).x;
        r3.y = asuint(fxo_ssa_771_0).y;
        r3.zw = fxo_ssa_630_0.zw;
    }
    else {
        precise float4 fxo_tmp_precise_s121 = (asfloat(uint4(asuint(fxo_tmp_ssa_s8).x, asuint(fxo_tmp_ssa_s8).y, asuint(fxo_tmp_ssa_s8).x, asuint(fxo_tmp_ssa_s8).x)) + (-float4(g_center.x, g_center.y, g_center.z, g_center.w).xyxx));
        uint4 fxo_tmp_ssa_s122 = asuint((fxo_tmp_precise_s121));
        precise float4 fxo_tmp_precise_s123 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s122).x, asuint(fxo_tmp_ssa_s122).y, asuint(fxo_tmp_ssa_s122).x, asuint(fxo_tmp_ssa_s122).y)), float4(1.0111111f, 1.0111111f, 1.0222223f, 1.0222223f), float4(g_center.x, g_center.y, g_center.z, g_center.w).xyxy);
        uint4 fxo_tmp_ssa_s124 = asuint((tex2Dlod(g_inputBufSampler, float4(asfloat(asuint(fxo_tmp_precise_s123).xyzw.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        precise float4 fxo_tmp_precise_s125 = (asfloat(fxo_tmp_ssa_s4) + asfloat(fxo_tmp_ssa_s124));
        uint4 fxo_tmp_ssa_s126 = asuint((tex2Dlod(g_inputBufSampler, float4(asfloat(asuint(fxo_tmp_precise_s123).xyzw.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        precise float4 fxo_tmp_precise_s127 = (fxo_tmp_precise_s125 + asfloat(fxo_tmp_ssa_s126));
        precise float4 fxo_tmp_precise_s128 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s122).x, asuint(fxo_tmp_ssa_s122).y, asuint(fxo_tmp_ssa_s122).x, asuint(fxo_tmp_ssa_s122).y)), float4(1.0333333f, 1.0333333f, 1.0444444f, 1.0444444f), float4(g_center.x, g_center.y, g_center.z, g_center.w).xyxy);
        uint4 fxo_tmp_ssa_s129 = asuint((tex2Dlod(g_inputBufSampler, float4(asfloat(asuint(fxo_tmp_precise_s128).xyzw.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        precise float4 fxo_tmp_precise_s130 = (fxo_tmp_precise_s127 + asfloat(fxo_tmp_ssa_s129));
        uint4 fxo_tmp_ssa_s131 = asuint((tex2Dlod(g_inputBufSampler, float4(asfloat(asuint(fxo_tmp_precise_s128).xyzw.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        precise float4 fxo_tmp_precise_s132 = (fxo_tmp_precise_s130 + asfloat(fxo_tmp_ssa_s131));
        precise float4 fxo_tmp_precise_s133 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s122).x, asuint(fxo_tmp_ssa_s122).y, asuint(fxo_tmp_ssa_s122).x, asuint(fxo_tmp_ssa_s122).y)), float4(1.0555556f, 1.0555556f, 1.0666667f, 1.0666667f), float4(g_center.x, g_center.y, g_center.z, g_center.w).xyxy);
        uint4 fxo_tmp_ssa_s134 = asuint((tex2Dlod(g_inputBufSampler, float4(asfloat(asuint(fxo_tmp_precise_s133).xyzw.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        precise float4 fxo_tmp_precise_s135 = (fxo_tmp_precise_s132 + asfloat(fxo_tmp_ssa_s134));
        uint4 fxo_tmp_ssa_s136 = asuint((tex2Dlod(g_inputBufSampler, float4(asfloat(asuint(fxo_tmp_precise_s133).xyzw.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        precise float4 fxo_tmp_precise_s137 = (fxo_tmp_precise_s135 + asfloat(fxo_tmp_ssa_s136));
        precise float4 fxo_tmp_precise_s138 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s122).x, asuint(fxo_tmp_ssa_s122).y, asuint(fxo_tmp_ssa_s122).x, asuint(fxo_tmp_ssa_s122).y)), float4(1.0777777f, 1.0777777f, 1.0888889f, 1.0888889f), float4(g_center.x, g_center.y, g_center.z, g_center.w).xyxy);
        uint4 fxo_tmp_ssa_s139 = asuint((tex2Dlod(g_inputBufSampler, float4(asfloat(asuint(fxo_tmp_precise_s138).xyzw.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        precise float4 fxo_tmp_precise_s140 = (fxo_tmp_precise_s137 + asfloat(fxo_tmp_ssa_s139));
        uint4 fxo_tmp_ssa_s141 = asuint((tex2Dlod(g_inputBufSampler, float4(asfloat(asuint(fxo_tmp_precise_s138).xyzw.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        precise float4 fxo_tmp_precise_s142 = (fxo_tmp_precise_s140 + asfloat(fxo_tmp_ssa_s141));
        precise float4 fxo_tmp_precise_s143 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s122).x, asuint(fxo_tmp_ssa_s122).y, asuint(fxo_tmp_ssa_s122).x, asuint(fxo_tmp_ssa_s122).x)), float4(1.1f, 1.1f, 0.0f, 0.0f), float4(g_center.x, g_center.y, g_center.z, g_center.w).xyxx);
        uint4 fxo_tmp_ssa_s144 = asuint((fxo_tmp_precise_s143));
        uint4 fxo_tmp_ssa_s145 = asuint((tex2Dlod(g_inputBufSampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s144).x, asuint(fxo_tmp_ssa_s144).y, asuint(fxo_tmp_ssa_s144).x, asuint(fxo_tmp_ssa_s144).x)).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
        precise float4 fxo_tmp_precise_s146 = (fxo_tmp_precise_s142 + asfloat(fxo_tmp_ssa_s145));
        precise float4 fxo_tmp_precise_s147 = (fxo_tmp_precise_s146 * float4(0.1f, 0.1f, 0.1f, 0.1f));
        g_outputBlurred[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(asuint(fxo_tmp_precise_s147).xyzw.xyzw);
        r0.xyzw = asuint(fxo_tmp_precise_s147).xyzw;
        r1.xyzw = fxo_tmp_ssa_s145.xyzw;
        r2.xyzw = fxo_tmp_ssa_s141.xyzw;
        r3.xyzw = fxo_tmp_ssa_s139.xyzw;
    }
    return;
}

[numthreads(8, 8, 1)]
void fxo_entry5(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xyxx) >= asuint(asuint(float4(asfloat(g_inputSizeX), asfloat(g_inputSizeY), asfloat(g_outputSizeX), asfloat(g_outputSizeY)).zwzz)))) ? 0xffffffffu : 0u)));
    r0.x = (asuint(uint4(fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y)) | asuint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))).x;
    r0.y = fxo_tmp_ssa_s1.y;
    if (asuint((r0.xxxx).x) != 0u) {
        return;
    }
    r0.xyzw = (asuint(float4(asfloat(g_inputSizeX), asfloat(g_inputSizeY), asfloat(g_outputSizeX), asfloat(g_outputSizeY)).zwzw) >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
    r1.xyzw = (uint4(dispatchThreadID, 0u).xyxy >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
    r2.xyzw = (asint((r1.zwwz + uint4(4294967295u, 4294967295u, 0u, 0u)))).xyzw;
    uint4 fxo_tmp_ssa_s2 = ((uint4)(asuint(max(asint(r2.xyxx), asint(uint4(0u, 0u, 0u, 0u))))));
    r2.xy = fxo_tmp_ssa_s2.xy;
    r0.xyzw = (asint((r0 + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u)))).xyzw;
    uint4 fxo_tmp_ssa_s3 = ((uint4)(min(asuint(r0.zwzz), asuint(r2.xzxx))));
    uint4 fxo_tmp_ssa_s4 = ((uint4)(min(asuint(r0.zwzz), asuint(r2.wyww))));
    uint4 fxo_tmp_ssa_s5 = ((uint4)(min(asuint(r0.zwzz), asuint(r1.zwzz))));
    r2.xy = fxo_tmp_ssa_s4.xy;
    r3.xy = fxo_tmp_ssa_s3.xy;
    r4.xy = fxo_tmp_ssa_s5.xy;
    r1.xyzw = (asint((r1 + uint4(1u, 0u, 0u, 1u)))).xyzw;
    uint4 fxo_tmp_ssa_s6 = ((uint4)(min(asuint(r0.zwxy), asuint(r1.zwxy))));
    uint4 fxo_ssa_130_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_138_0 = asuint((g_inputBuf.Load(asint(uint4(r3.x, r3.y, fxo_ssa_130_0.z, fxo_ssa_130_0.w)).xyz).xyzw));
    uint4 fxo_ssa_147_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_155_0 = asuint((g_inputBuf.Load(asint(uint4(r2.x, r2.y, fxo_ssa_147_0.z, fxo_ssa_147_0.w)).xyz).xyzw));
    precise float4 fxo_precise_164 = (asfloat(fxo_ssa_155_0) * float4(0.07958948f, 0.07958948f, 0.07958948f, 0.07958948f));
    precise float4 fxo_precise_174 = mad(asfloat(fxo_ssa_138_0), float4(0.078799516f, 0.078799516f, 0.078799516f, 0.078799516f), fxo_precise_164);
    uint4 fxo_ssa_186_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_194_0 = asuint((g_inputBuf.Load(asint(uint4(r4.x, r4.y, fxo_ssa_186_0.z, fxo_ssa_186_0.w)).xyz).xyzw));
    precise float4 fxo_precise_203 = mad(asfloat(fxo_ssa_194_0), float4(0.07958948f, 0.07958948f, 0.07958948f, 0.07958948f), fxo_precise_174);
    uint4 fxo_ssa_220_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_228_0 = asuint((g_inputBuf.Load(asint(uint4(fxo_tmp_ssa_s6.z, fxo_tmp_ssa_s6.w, fxo_ssa_220_0.z, fxo_ssa_220_0.w)).xyz).xyzw));
    precise float4 fxo_precise_237 = mad(asfloat(fxo_ssa_228_0), float4(0.078799516f, 0.078799516f, 0.078799516f, 0.078799516f), fxo_precise_203);
    uint4 fxo_ssa_249_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_257_0 = asuint((g_inputBuf.Load(asint(uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.y, fxo_ssa_249_0.z, fxo_ssa_249_0.w)).xyz).xyzw));
    precise float4 fxo_precise_266 = mad(asfloat(fxo_ssa_257_0), float4(0.077243045f, 0.077243045f, 0.077243045f, 0.077243045f), fxo_precise_237);
    precise float4 fxo_precise_278 = (fxo_precise_266 * float4(2.5379355f, 2.5379355f, 2.5379355f, 2.5379355f));
    g_upsampledOutputTexture[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(asuint(fxo_precise_278).xyzw.xyzw);
    r0.xyzw = asuint(fxo_precise_278).xyzw;
    r1.xyzw = asuint(fxo_precise_237).xyzw;
    r2.xyzw = fxo_ssa_228_0.xyzw;
    r3.zw = fxo_ssa_130_0.zw;
    r4.zw = fxo_ssa_186_0.zw;
    return;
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

