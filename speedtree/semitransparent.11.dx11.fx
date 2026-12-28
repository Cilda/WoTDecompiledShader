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

struct SpeedTreeInstanceConstantPacked
{
    float4 m_row0;
    float4 m_row1;
    float4 m_row2;
    float4 m_row3;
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

ubuffer WindAnimation
{
    float4x4 g_windMatrices[6];
    float4 g_leafAngles[64];
    float4x4 g_prevWindMatrices[6];
    float4 g_prevLeafAngles[64];
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
SpeedTreeInstanceConstantPacked g_instance;
float4 g_material[2];
float g_leafLightAdj;
float4 g_leafAngleScalars;
float4 g_billboardCameraRotation;
float4 g_leafUnitSquare[5] = { float4(0.5, 0.5, 0.0, 0.0), float4(-0.5, 0.5, 0.0, 0.0), float4(-0.5, -0.5, 0.0, 0.0), float4(0.5, -0.5, 0.0, 0.0), float4(0.0, 0.0, 0.0, 0.0) };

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
Texture2D g_diffuseMap;
Texture2D g_normalMap;

sampler speedTreeDiffuseSampler = sampler_state
{
    Texture = g_diffuseMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
};

struct VS_OUTPUT_2
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float3 normal0 : NORMAL0;
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float3 binormal0 : BINORMAL0;
    float3 tangent0 : TANGENT0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    float3 normal0 : NORMAL0;
    float4 texcoord0 : TEXCOORD0;
    float3 tangent0 : TANGENT0;
};

struct VS_INPUT_2
{
    float4 position0 : POSITION0;
    float3 normal0 : NORMAL0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float3 tangent0 : TANGENT0;
    float2 binormal0 : BINORMAL0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 product = input.position0.xyz * g_instance.m_row2.xyz;
    float3 sum = g_instance.m_row0.w * product
        + (g_instance.m_row0.yzx * product.zxy - product.yzx * g_instance.m_row0.zxy);
    float3 sum1 = (g_instance.m_row0.xyz * sum.yzx - sum * g_instance.m_row0.yzx) * 2.0 + product.zxy
        + g_instance.m_row1.zxy;
    float3 sum2 = g_instance.m_row0.w * input.texcoord0
        + (g_instance.m_row0.yzx * input.texcoord0.zxy - input.texcoord0.yzx * g_instance.m_row0.zxy);
    float3 sum3 = (g_instance.m_row0.xyz * sum2.yzx - sum2 * g_instance.m_row0.yzx) * 2.0 + input.texcoord0.zxy;
    float3 direction = normalize(input.tangent0.yzx * input.binormal0.zxy - input.binormal0.yzx * input.tangent0.zxy);
    float3 sum4 = g_instance.m_row0.w * direction
        + (g_instance.m_row0.yzx * direction.zxy - direction.yzx * g_instance.m_row0.zxy);
    float4 factor = saturate((sum1.yxyx - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value = max(factor.yw, factor.xz);
    float3 sum5 = sum1 - g_cameraPos.zxy;
    float value1 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value.y, value.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - sum1.z * 0.001) * g_fogParams.m_scatterStartEnabled.w) : 0.0;
    float dotProduct = dot(sum5.yzx, sum5.yzx);
    float product1 = (0.001 < abs(sum5.z) ? sum5.z : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product1)) * g_fogParamsView.x / product1;
    float value2 = rsqrt(dotProduct);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct * value2 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0,
        value1);
    float sum6 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    float3 product2 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    bool condition = 0.0 != g_localFogForwardEnable.x;

    output.sv_position0 = mul(float4(sum1.yzx, 1.0), g_viewProjMat);
    output.texcoord0 = float3(input.texcoord1, 1.3294117 - (1.0 - g_instance.m_row3.z)
        * abs(dot(sum3.yzx / length(sum3.yzx), g_cameraDir)));
    output.texcoord1 = (g_instance.m_row0.yzx * sum4.zxy - sum4.yzx * g_instance.m_row0.zxy) * 2.0 + direction;
    output.texcoord2 = float4(condition ? product2 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product2, condition ? sum6 * g_localFogForwardParams.w : sum6);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 diffuseMapSample = tex2D(speedTreeDiffuseSampler, input.texcoord0.xy);

    if (diffuseMapSample.w - input.texcoord0.z < 0.0)
    {
        discard;
    }

    float3 product = lerp(g_leafLightAdj, 1.0, saturate(dot(-g_sunLight.m_dir, input.texcoord1)))
        * g_sunLight.m_color.xyz * g_material[0].xyz;
    float sum = g_material[1].x * max(dot(g_sh9[0], float4(1.0, input.texcoord1.yzx)), 0.0001) + product.x;
    float sum1 = g_material[1].y * max(dot(g_sh9[1], float4(1.0, input.texcoord1.yzx)), 0.0001) + product.y;
    float sum2 = g_material[1].z * max(dot(g_sh9[2], float4(1.0, input.texcoord1.yzx)), 0.0001) + product.z;

    output.sv_target0 = float4(diffuseMapSample.x * sum * input.texcoord2.w + input.texcoord2.x, diffuseMapSample.y
        * sum1 * input.texcoord2.w + input.texcoord2.y, diffuseMapSample.z * sum2 * input.texcoord2.w
        + input.texcoord2.z, diffuseMapSample.w * g_instance.m_row3.y);

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    float3 product = input.position0.xyz * g_instance.m_row2.xyz;
    float3 sum = g_instance.m_row0.w * product
        + (g_instance.m_row0.yzx * product.zxy - product.yzx * g_instance.m_row0.zxy);
    float3 sum1 = g_instance.m_row0.w * input.texcoord0
        + (g_instance.m_row0.yzx * input.texcoord0.zxy - input.texcoord0.yzx * g_instance.m_row0.zxy);
    float3 sum2 = (g_instance.m_row0.xyz * sum1.yzx - sum1 * g_instance.m_row0.yzx) * 2.0 + input.texcoord0.zxy;

    output.sv_position0 = mul(float4((g_instance.m_row0.yzx * sum.zxy - sum.yzx * g_instance.m_row0.zxy) * 2.0
        + product + g_instance.m_row1.xyz, 1.0), g_viewProjMat);
    output.texcoord0 = float3(input.texcoord1, 1.3294117 - (1.0 - g_instance.m_row3.z)
        * abs(dot(sum2.yzx / length(sum2.yzx), g_cameraDir)));

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;

    if (tex2D(speedTreeDiffuseSampler, input.texcoord0.xy).w - input.texcoord0.z < 0.0)
    {
        discard;
    }

    output.sv_target0 = 0.0;

    return output;
}

VS_OUTPUT fxo_entry4(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    float3 product = input.position0.xyz * g_instance.m_row2.xyz;
    float3 sum = g_instance.m_row0.w * product
        + (g_instance.m_row0.yzx * product.zxy - product.yzx * g_instance.m_row0.zxy);
    float3 sum1 = (g_instance.m_row0.xyz * sum.yzx - sum * g_instance.m_row0.yzx) * 2.0 + product.zxy
        + g_instance.m_row1.zxy;
    float3 sum2 = g_instance.m_row0.w * input.normal0
        + (g_instance.m_row0.yzx * input.normal0.zxy - input.normal0.yzx * g_instance.m_row0.zxy);
    float4 factor = saturate((sum1.yxyx - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value = max(factor.yw, factor.xz);
    float3 sum3 = sum1 - g_cameraPos.zxy;
    float value1 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value.y, value.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - sum1.z * 0.001) * g_fogParams.m_scatterStartEnabled.w) : 0.0;
    float dotProduct = dot(sum3.yzx, sum3.yzx);
    float product1 = (0.001 < abs(sum3.z) ? sum3.z : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product1)) * g_fogParamsView.x / product1;
    float value2 = rsqrt(dotProduct);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct * value2 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0,
        value1);
    float sum4 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    float3 product2 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    bool condition = 0.0 != g_localFogForwardEnable.x;

    output.sv_position0 = mul(float4(sum1.yzx, 1.0), g_viewProjMat);
    output.texcoord0 = float3(input.texcoord0.xy, g_instance.m_row3.z);
    output.texcoord1 = (g_instance.m_row0.yzx * sum2.zxy - sum2.yzx * g_instance.m_row0.zxy) * 2.0 + input.normal0;
    output.texcoord2 = float4(condition ? product2 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product2, condition ? sum4 * g_localFogForwardParams.w : sum4);

    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float3 product = saturate(dot(-g_sunLight.m_dir, input.texcoord1)) * g_sunLight.m_color.xyz * g_material[0].xyz;
    float sum = g_material[1].x * max(dot(g_sh9[0], float4(1.0, input.texcoord1.yzx)), 0.0001) + product.x;
    float sum1 = g_material[1].y * max(dot(g_sh9[1], float4(1.0, input.texcoord1.yzx)), 0.0001) + product.y;
    float sum2 = g_material[1].z * max(dot(g_sh9[2], float4(1.0, input.texcoord1.yzx)), 0.0001) + product.z;
    float4 diffuseMapSample = tex2D(speedTreeDiffuseSampler, input.texcoord0.xy);

    output.sv_target0 = float4(sum * diffuseMapSample.x * input.texcoord2.w + input.texcoord2.x, sum1
        * diffuseMapSample.y * input.texcoord2.w + input.texcoord2.y, sum2 * diffuseMapSample.z * input.texcoord2.w
        + input.texcoord2.z, diffuseMapSample.w * g_instance.m_row3.y);

    return output;
}

VS_OUTPUT_1 fxo_entry6(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    float3 product = input.position0.xyz * g_instance.m_row2.xyz;
    float3 sum = g_instance.m_row0.w * product
        + (g_instance.m_row0.yzx * product.zxy - product.yzx * g_instance.m_row0.zxy);

    output.sv_position0 = mul(float4((g_instance.m_row0.yzx * sum.zxy - sum.yzx * g_instance.m_row0.zxy) * 2.0
        + product + g_instance.m_row1.xyz, 1.0), g_viewProjMat);
    output.texcoord0 = float3(input.texcoord0.xy, g_instance.m_row3.z);

    return output;
}

PS_OUTPUT fxo_entry7(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;

    if (tex2D(speedTreeDiffuseSampler, input.texcoord0.xy).w - input.texcoord0.z < 0.0)
    {
        discard;
    }

    output.sv_target0 = 0.0;

    return output;
}

VS_OUTPUT_2 fxo_entry8(VS_INPUT_2 input)
{
    VS_OUTPUT_2 output;
    float3 product = input.position0.xyz * g_instance.m_row2.xyz;
    float3 sum = g_instance.m_row0.w * product
        + (g_instance.m_row0.yzx * product.zxy - product.yzx * g_instance.m_row0.zxy);
    float3 transformed = mul(float4((g_instance.m_row0.yzx * sum.zxy - sum.yzx * g_instance.m_row0.zxy) * 2.0 + product
        + g_instance.m_row1.xyz, 1.0), g_viewMat).xyz;
    uint value = uint(input.texcoord2.y);
    float product1 = g_instance.m_row1.w * 7.0;
    float4 product2 = product1 * (input.binormal0.xyxy + g_leafUnitSquare[value].xyxy) * input.texcoord1.zwzw
        * g_billboardCameraRotation;
    float4 transformed1 = mul(float4(float3(transformed.xy + (product2.yw + product2.xz), transformed.z + product1
        * g_leafUnitSquare[value].z * input.texcoord1.z), 1.0), g_projMat);
    float3 sum1 = g_instance.m_row0.w * input.normal0
        + (g_instance.m_row0.yzx * input.normal0.zxy - input.normal0.yzx * g_instance.m_row0.zxy);
    float3 sum2 = transformed1.w * g_invViewProjMat[3].xyz + mul(transformed1.xyz, (float3x3)g_invViewProjMat);
    float3 sum3 = sum2 - g_cameraPos.xyz;
    float4 factor = saturate((sum2.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value1 = max(factor.yw, factor.xz);
    float value2 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - sum2.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value1.y, value1.x) : 0.0;
    float dotProduct = dot(sum3, sum3);
    float product3 = (0.001 < abs(sum3.y) ? sum3.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product3)) * g_fogParamsView.x / product3;
    float value3 = rsqrt(dotProduct);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct * value3 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0,
        value2);
    float sum4 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    float3 product4 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    bool condition = 0.0 != g_localFogForwardEnable.x;

    output.sv_position0 = transformed1;
    output.texcoord0 = float4(input.texcoord0.xy, input.texcoord2.z, g_instance.m_row3.z);
    output.texcoord1 = (g_instance.m_row0.yzx * sum1.zxy - sum1.yzx * g_instance.m_row0.zxy) * 2.0 + input.normal0;
    output.texcoord2 = float4(condition ? product4 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product4, condition ? sum4 * g_localFogForwardParams.w : sum4);

    return output;
}

PS_OUTPUT fxo_entry9(VS_OUTPUT_2 input)
{
    PS_OUTPUT output;
    float3 product = lerp(g_leafLightAdj, 1.0, saturate(dot(-g_sunLight.m_dir, input.texcoord1)))
        * g_sunLight.m_color.xyz * g_material[0].xyz;
    float sum = g_material[1].x * max(dot(g_sh9[0], float4(1.0, input.texcoord1.yzx)), 0.0001) + product.x;
    float sum1 = g_material[1].y * max(dot(g_sh9[1], float4(1.0, input.texcoord1.yzx)), 0.0001) + product.y;
    float sum2 = g_material[1].z * max(dot(g_sh9[2], float4(1.0, input.texcoord1.yzx)), 0.0001) + product.z;
    float4 diffuseMapSample = tex2D(speedTreeDiffuseSampler, input.texcoord0.xy);
    float3 product1 = diffuseMapSample.xyz * input.texcoord0.z;

    output.sv_target0 = float4(sum * product1.x * input.texcoord2.w + input.texcoord2.x, sum1 * product1.y
        * input.texcoord2.w + input.texcoord2.y, sum2 * product1.z * input.texcoord2.w + input.texcoord2.z,
        diffuseMapSample.w * g_instance.m_row3.y);

    return output;
}

VS_OUTPUT_1 fxo_entry10(VS_INPUT_2 input)
{
    VS_OUTPUT_1 output;
    float3 product = input.position0.xyz * g_instance.m_row2.xyz;
    float3 sum = g_instance.m_row0.w * product
        + (g_instance.m_row0.yzx * product.zxy - product.yzx * g_instance.m_row0.zxy);
    float3 transformed = mul(float4((g_instance.m_row0.yzx * sum.zxy - sum.yzx * g_instance.m_row0.zxy) * 2.0 + product
        + g_instance.m_row1.xyz, 1.0), g_viewMat).xyz;
    uint value = uint(input.texcoord2.y);
    float product1 = g_instance.m_row1.w * 7.0;
    float4 product2 = product1 * (input.binormal0.xyxy + g_leafUnitSquare[value].xyxy) * input.texcoord1.zwzw
        * g_billboardCameraRotation;

    output.sv_position0 = mul(float4(float3(transformed.xy + (product2.yw + product2.xz), transformed.z + product1
        * g_leafUnitSquare[value].z * input.texcoord1.z), 1.0), g_projMat);
    output.texcoord0 = float3(input.texcoord0.xy, g_instance.m_row3.z);

    return output;
}

PS_OUTPUT fxo_entry11(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;

    if (tex2D(speedTreeDiffuseSampler, input.texcoord0.xy).w - input.texcoord0.z < 0.0)
    {
        discard;
    }

    output.sv_target0 = 0.0;

    return output;
}

technique BILLBOARD_ALPHA
{
    pass Pass_0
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = EQUAL;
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
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

technique BILLBOARD_DEPTH
{
    pass Pass_0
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
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry3();
    }
}

technique BRANCH_ALPHA
{
    pass Pass_0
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = EQUAL;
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
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry5();
    }
}

technique BRANCH_DEPTH
{
    pass Pass_0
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
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry6();
        PixelShader = compile ps_4_0 fxo_entry7();
    }
}

technique FROND_ALPHA
{
    pass Pass_0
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = EQUAL;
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
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry5();
    }
}

technique FROND_DEPTH
{
    pass Pass_0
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
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry6();
        PixelShader = compile ps_4_0 fxo_entry7();
    }
}

technique LEAF_ALPHA
{
    pass Pass_0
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = EQUAL;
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
        VertexShader = compile vs_4_0 fxo_entry8();
        PixelShader = compile ps_4_0 fxo_entry9();
    }
}

technique LEAF_DEPTH
{
    pass Pass_0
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
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry10();
        PixelShader = compile ps_4_0 fxo_entry11();
    }
}

