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
float4 g_srcMapDRRParams;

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
selection bool alphaTestEnable = true : [true, false];
selection bool g_useHighQuality = true : [true, false];
selection bool g_useAlpha = false : [true, false];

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
Texture2D g_srcMap;

sampler g_EnvBRDFLutSampler = sampler_state
{
    Texture = g_EnvBRDFLut;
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

sampler speedTreeNormalSampler = sampler_state
{
    Texture = g_normalMap;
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

sampler bbNormalSampler = sampler_state
{
    Texture = g_normalMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_srcMapSampler = sampler_state
{
    Texture = g_srcMap;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    float3 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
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
    float2 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    float3 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
};

struct VS_OUTPUT_3
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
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

struct VS_INPUT_3
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 product = input.position0.xyz * g_instance.m_row2.xyz;
    float3 sum = g_instance.m_row0.w * product
        + (g_instance.m_row0.yzx * product.zxy - product.yzx * g_instance.m_row0.zxy);
    float3 sum1 = (g_instance.m_row0.xyz * sum.yzx - sum * g_instance.m_row0.yzx) * 2.0 + product.zxy
        + g_instance.m_row1.zxy;
    float4 transformed = mul(float4(sum1.yzx, 1.0), g_jitteredViewProjMat);
    float3 sum2 = g_instance.m_row0.w * input.texcoord0
        + (g_instance.m_row0.yzx * input.texcoord0.zxy - input.texcoord0.yzx * g_instance.m_row0.zxy);
    float3 sum3 = (g_instance.m_row0.xyz * sum2.yzx - sum2 * g_instance.m_row0.yzx) * 2.0 + input.texcoord0.zxy;
    float vectorLength = length(sum3.yzx);
    float3 ratio = sum3 / vectorLength;
    float sum4 = vectorLength - 0.005;
    float dotProduct = dot(normalize(ratio.yx), normalize(g_cameraDir.xz));
    float3 sum5 = g_instance.m_row0.w * input.tangent0
        + (g_instance.m_row0.yzx * input.tangent0.zxy - input.tangent0.yzx * g_instance.m_row0.zxy);
    float3 sum6 = (g_instance.m_row0.xyz * sum5.yzx - sum5 * g_instance.m_row0.yzx) * 2.0 + input.tangent0.zxy;
    float3 sum7 = g_instance.m_row0.w * input.binormal0
        + (g_instance.m_row0.yzx * input.binormal0.zxy - input.binormal0.yzx * g_instance.m_row0.zxy);
    float3 sum8 = (g_instance.m_row0.xyz * sum7.yzx - sum7 * g_instance.m_row0.yzx) * 2.0 + input.binormal0.zxy;
    float4 factor = saturate((sum1.yxyx - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value = max(factor.yw, factor.xz);
    float3 sum9 = sum1 - g_cameraPos.zxy;
    float value1 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value.y, value.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - sum1.z * 0.001) * g_fogParams.m_scatterStartEnabled.w) : 0.0;
    float dotProduct1 = dot(sum9.yzx, sum9.yzx);
    float product1 = (0.001 < abs(sum9.z) ? sum9.z : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio1 = (1.0 - exp2(-product1)) * g_fogParamsView.x / product1;
    float value2 = rsqrt(dotProduct1);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct1 * value2 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio1)), 1.0),
        1.0, value1);
    float sum10 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    float3 product2 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    bool condition = 0.0 != g_localFogForwardEnable.x;

    output.sv_position0 = transformed;
    output.texcoord0 = float2(transformed.w, g_instance.m_row2.w);
    output.texcoord1 = float3(input.texcoord1, abs(dotProduct) < sum4 && abs(ratio.z) < 0.1 ? 1.1 : 1.3294117
        - (1.0 - g_instance.m_row3.z) * abs(dot(ratio.yzx, g_cameraDir)));
    output.texcoord2 = sum6.yzx;
    output.texcoord3 = sum8.yzx;
    output.texcoord4 = normalize(sum6.zxy * sum8 - sum6 * sum8.zxy);
    output.texcoord5 = sum1.yzx;
    output.texcoord6 = float4(condition ? product2 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product2, condition ? sum10 * g_localFogForwardParams.w : sum10);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool AlphaTestEnable)
{
    PS_OUTPUT output;
    float4 diffuseMapSample = tex2D(speedTreeDiffuseSampler, input.texcoord1.xy);

    if (diffuseMapSample.w - input.texcoord1.z < 0.0)
    {
        discard;
    }

    float4 normalMapSample = tex2D(bbNormalSampler, input.texcoord1.xy);
    float3 sum = normalMapSample.xyz * 2.0 - 1.0;
    float3 direction = normalize(sum.z * input.texcoord4 + (sum.x * input.texcoord3 + sum.y * input.texcoord2));
    float4 product = direction.yzzx * direction.xyzz;
    float dotProduct = dot(g_sh9[4], product);
    float dotProduct1 = dot(g_sh9[5], product);
    float3 product1 = g_sh9[6].xyz * (direction.x * direction.x - direction.y * direction.y);
    float sum1 = product1.x + dot(g_sh9[3], product);
    float3 power = pow(diffuseMapSample.xyz, g_gammaCorrection.x);
    float product2 = power.y
        * (max(product1.y + dotProduct + (dot(g_sh9[1].wyz, direction) + g_sh9[1].x), 0.0001)
        * g_sunLight.m_ambientTint.y);
    float product3 = power.z
        * (max(product1.z + dotProduct1 + (dot(g_sh9[2].wyz, direction) + g_sh9[2].x), 0.0001)
        * g_sunLight.m_ambientTint.z);
    float sum2 = 1.0 - normalMapSample.w * normalMapSample.w;
    float3 direction1 = normalize(g_cameraPos.xyz - input.texcoord5);
    float dotProduct2 = dot(direction1, direction);
    float factor = saturate(dot(direction, -g_sunLight.m_dir));
    float dotProduct3 = dot(-g_sunLight.m_dir, normalize(direction1 - g_sunLight.m_dir));
    float sum3 = (sum2 * sum2 + max(0.3 - abs(normalMapSample.w) * 1.3, 0.0)) * (dotProduct3 * dotProduct3) * 2.5 - 1.0;
    float factor1 = saturate(tex2Dlod(g_EnvBRDFLutSampler, float4(float2(sum2, abs(dotProduct2)), 0.0, 0.0)).z);
    float value = exp2(factor * (factor * -5.55473 - 6.98316));
    float sum4 = sum3 * exp2(abs(dotProduct2) * (abs(dotProduct2) * -5.55473 - 6.98316)) + 1.0;
    float3 product4 = power * ((sum3 * value + 1.0) * sum4 * factor * 0.3183099)
        * (g_HDRParams.y * g_sunLight.m_color.xyz);
    float sum5 = power.x * (max(sum1 + (dot(g_sh9[0].wyz, direction) + g_sh9[0].x), 0.0001)
        * g_sunLight.m_ambientTint.x) * factor1 + product4.x;

    output.sv_target0 = float4(sum5 * input.texcoord6.w + input.texcoord6.x, (product2 * factor1 + product4.y)
        * input.texcoord6.w + input.texcoord6.y, (product3 * factor1 + product4.z) * input.texcoord6.w
        + input.texcoord6.z, max(g_instance.m_row3.y, AlphaTestEnable ? 0.5 : 0.0) * diffuseMapSample.w);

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

VS_OUTPUT fxo_entry4(VS_INPUT_1 input, uniform bool UseHighQuality)
{
    VS_OUTPUT output;
    float3 product = input.position0.xyz * g_instance.m_row2.xyz;
    float3 sum = g_instance.m_row0.w * product
        + (g_instance.m_row0.yzx * product.zxy - product.yzx * g_instance.m_row0.zxy);
    float3 sum1 = (g_instance.m_row0.xyz * sum.yzx - sum * g_instance.m_row0.yzx) * 2.0 + product.zxy;
    float2 sum2 = input.texcoord0.zw + g_instance.m_row3.x;
    float2 value = frac(sum2);
    float2 product1 = value * g_instance.m_row3.w;
    int2 value1 = int2((sum2 - value * g_instance.m_row3.w) * 0.3);
    float3 blended = lerp(sum1, sum1.x * g_windMatrices[value1.x][2].zxy
        + (sum1.y * g_windMatrices[value1.x][0].zxy + sum1.z * g_windMatrices[value1.x][1].zxy), product1.x);
    float3 sum3 = lerp(blended, blended.x * g_windMatrices[value1.y][2].zxy
        + (blended.y * g_windMatrices[value1.y][0].zxy + blended.z * g_windMatrices[value1.y][1].zxy), product1.y)
        + g_instance.m_row1.zxy;
    float4 transformed = mul(float4(sum3.yzx, 1.0), g_viewProjMat);
    float3 sum4 = g_instance.m_row0.w * input.normal0
        + (g_instance.m_row0.yzx * input.normal0.zxy - input.normal0.yzx * g_instance.m_row0.zxy);
    float3 sum5 = (g_instance.m_row0.xyz * sum4.yzx - sum4 * g_instance.m_row0.yzx) * 2.0 + input.normal0.zxy;
    float4 factor = saturate((sum3.yxyx - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value2 = max(factor.yw, factor.xz);
    float3 sum8 = sum3 - g_cameraPos.zxy;
    float value3 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value2.y, value2.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - sum3.z * 0.001) * g_fogParams.m_scatterStartEnabled.w) : 0.0;
    float dotProduct = dot(sum8.yzx, sum8.yzx);
    float product2 = (0.001 < abs(sum8.z) ? sum8.z : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product2)) * g_fogParamsView.x / product2;
    float value4 = rsqrt(dotProduct);
    float blended1 = lerp(1.0
        - min(exp2(-(max(dotProduct * value4 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0,
        value3);
    float sum9 = 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y;
    float3 product3 = blended1 * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    bool condition = 0.0 != g_localFogForwardEnable.x;

    output.sv_position0 = transformed;
    output.texcoord0 = float2(transformed.w, g_instance.m_row2.w);
    output.texcoord1 = float3(input.texcoord0.xy, g_instance.m_row3.z);
    output.texcoord2 = sum5.yzx;
    output.texcoord5 = sum3.yzx;
    output.texcoord6 = float4(condition ? product3 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product3, condition ? sum9 * g_localFogForwardParams.w : sum9);

    float3 sum7;

    if (UseHighQuality)
    {
        float3 sum6 = g_instance.m_row0.w * input.tangent0
            + (g_instance.m_row0.yzx * input.tangent0.zxy - input.tangent0.yzx * g_instance.m_row0.zxy);

        sum7 = (g_instance.m_row0.xyz * sum6.yzx - sum6 * g_instance.m_row0.yzx) * 2.0 + input.tangent0.zxy;
        output.texcoord3 = sum7.yzx;
    }
    else
    {
        output.texcoord3 = 0.0;
        output.texcoord4 = 0.0;
    }

    if (UseHighQuality)
    {
        output.texcoord4 = normalize(sum5.zxy * sum7 - sum5 * sum7.zxy);
    }

    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT input, uniform bool UseAlpha, uniform bool UseHighQuality)
{
    PS_OUTPUT output;
    float4 normalMapSample = tex2D(speedTreeNormalSampler, input.texcoord1.xy);
    float4 diffuseMapSample = tex2D(speedTreeDiffuseSampler, input.texcoord1.xy);
    float3 power = pow(diffuseMapSample.xyz, g_gammaCorrection.x);
    float sum1 = 1.0 - normalMapSample.w * normalMapSample.w;
    float3 direction1 = normalize(g_cameraPos.xyz - input.texcoord5);
    float dotProduct3 = dot(-g_sunLight.m_dir, normalize(direction1 - g_sunLight.m_dir));
    float sum2 = (sum1 * sum1 + max(0.3 - abs(normalMapSample.w) * 1.3, 0.0)) * (dotProduct3 * dotProduct3) * 2.5 - 1.0;
    float3 product4 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float product6 = max(g_instance.m_row3.y, UseAlpha ? 0.5 : 0.0) * diffuseMapSample.w;
    float3 direction;

    if (!UseHighQuality)
    {
        direction = normalize(input.texcoord2);
    }
    else
    {
        float3 sum = normalMapSample.xyz * 2.0 - 1.0;

        direction = normalize(sum.z * input.texcoord2 + (sum.x * input.texcoord3 + sum.y * input.texcoord4));
    }

    float value = direction.x * direction.x - direction.y * direction.y;
    float4 value1 = direction.yzzx * direction.xyzz;
    float dotProduct = dot(g_sh9[3], value1);
    float dotProduct1 = dot(g_sh9[4], value1);
    float3 product = g_sh9[6].xyz * value;
    float product1 = max(product.z + dot(g_sh9[5], value1) + (dot(g_sh9[2].wyz, direction) + g_sh9[2].x), 0.0001)
        * g_sunLight.m_ambientTint.z;
    float product2 = max(product.x + dotProduct + (dot(g_sh9[0].wyz, direction) + g_sh9[0].x), 0.0001)
        * g_sunLight.m_ambientTint.x * power.x;
    float product3 = max(product.y + dotProduct1 + (dot(g_sh9[1].wyz, direction) + g_sh9[1].x), 0.0001)
        * g_sunLight.m_ambientTint.y * power.y;
    float dotProduct2 = dot(direction1, direction);
    float factor = saturate(dot(direction, -g_sunLight.m_dir));
    float factor1 = saturate(tex2Dlod(g_EnvBRDFLutSampler, float4(float2(sum1, abs(dotProduct2)), 0.0, 0.0)).z);
    float value2 = exp2(abs(dotProduct2) * (abs(dotProduct2) * -5.55473 - 6.98316));
    float value3 = exp2(factor * (factor * -5.55473 - 6.98316));
    float3 product5 = (sum2 * value3 + 1.0) * (sum2 * value2 + 1.0) * factor * 0.3183099 * power * product4;

    output.sv_target0 = float4((product2 * factor1 + product5.x) * input.texcoord6.w + input.texcoord6.x,
        (product3 * factor1 + product5.y) * input.texcoord6.w + input.texcoord6.y,
        (product1 * power.z * factor1 + product5.z) * input.texcoord6.w + input.texcoord6.z, product6);

    return output;
}

VS_OUTPUT_1 fxo_entry6(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    float3 product = input.position0.xyz * g_instance.m_row2.xyz;
    float3 sum = g_instance.m_row0.w * product
        + (g_instance.m_row0.yzx * product.zxy - product.yzx * g_instance.m_row0.zxy);
    float3 sum1 = (g_instance.m_row0.xyz * sum.yzx - sum * g_instance.m_row0.yzx) * 2.0 + product.zxy;
    float2 sum2 = input.texcoord0.zw + g_instance.m_row3.x;
    float2 value = frac(sum2);
    float2 product1 = value * g_instance.m_row3.w;
    int2 value1 = int2((sum2 - value * g_instance.m_row3.w) * 0.3);
    float3 blended = lerp(sum1, sum1.x * g_windMatrices[value1.x][2].zxy
        + (sum1.y * g_windMatrices[value1.x][0].zxy + sum1.z * g_windMatrices[value1.x][1].zxy), product1.x);

    output.sv_position0 = mul(float4(lerp(blended.yzx, blended.x * g_windMatrices[value1.y][2].xyz
        + (blended.y * g_windMatrices[value1.y][0].xyz + blended.z * g_windMatrices[value1.y][1].xyz), product1.y)
        + g_instance.m_row1.xyz, 1.0), g_viewProjMat);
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

VS_OUTPUT_2 fxo_entry8(VS_INPUT_2 input, uniform bool UseHighQuality)
{
    VS_OUTPUT_2 output;
    uint value2 = uint(input.texcoord2.y);
    float product11 = g_instance.m_row1.w * 7.0;
    float product12 = product11 * g_leafUnitSquare[value2].z * input.texcoord1.z;
    float4 product13 = product11 * (input.binormal0.xyxy + g_leafUnitSquare[value2].xyxy) * input.texcoord1.zwzw
        * g_billboardCameraRotation;
    float2 sum7 = product13.yw + product13.xz;
    float3 product15 = input.position0.xyz * g_instance.m_row2.xyz;
    float3 sum11 = g_instance.m_row0.w * product15
        + (g_instance.m_row0.yzx * product15.zxy - product15.yzx * g_instance.m_row0.zxy);
    float3 sum12 = (g_instance.m_row0.xyz * sum11.yzx - sum11 * g_instance.m_row0.yzx) * 2.0 + product15.zxy;
    float2 sum13 = input.texcoord0.zw + g_instance.m_row3.x;
    float2 value10 = frac(sum13);
    float2 product16 = value10 * g_instance.m_row3.w;
    int2 value11 = int2((sum13 - value10 * g_instance.m_row3.w) * 0.3);
    float3 blended = lerp(sum12, sum12.x * g_windMatrices[value11.x][2].zxy
        + (sum12.y * g_windMatrices[value11.x][0].zxy + sum12.z * g_windMatrices[value11.x][1].zxy), product16.x);
    float3 transformed = mul(float4(lerp(blended.yzx, blended.x * g_windMatrices[value11.y][2].xyz
        + (blended.y * g_windMatrices[value11.y][0].xyz + blended.z * g_windMatrices[value11.y][1].xyz), product16.y)
        + g_instance.m_row1.xyz, 1.0), g_viewMat).xyz;
    float3 sum19 = g_instance.m_row0.w * input.normal0
        + (g_instance.m_row0.yzx * input.normal0.zxy - input.normal0.yzx * g_instance.m_row0.zxy);
    float3 sum20 = (g_instance.m_row0.xyz * sum19.yzx - sum19 * g_instance.m_row0.yzx) * 2.0 + input.normal0.zxy;
    bool condition = 0.0 != g_localFogForwardEnable.x;

    output.texcoord1 = float4(input.texcoord0.xy, input.texcoord2.z, g_instance.m_row3.z);
    output.texcoord4 = sum20.yzx;

    float sum6, sum8, sum4, sum9, sum10, sum5, value8;
    float3 sum18;

    if (UseHighQuality)
    {
        float product = input.texcoord1.y * 0.5;
        float value = sin(product);
        float value1 = cos(product);
        uint value3 = uint(input.texcoord2.x);
        float product1 = value * 0.0;
        float product2 = (input.texcoord1.x - g_leafAngleScalars.y * g_leafAngles[value3].y) * 0.5;
        float value4 = sin(product2);
        float value5 = cos(product2);
        float product3 = product1 * value5;
        float product4 = value4 * 0.0;
        float product5 = value1 * value5;
        float product6 = product1 * product4;
        float product7 = product4 * value1;
        float sum = product7 + (value * value4 + product3);
        float sum1 = product7 + (product6 + value * value5);
        float sum2 = value4 * value1 + (product6 + product3);
        float product8 = g_leafAngleScalars.x * g_leafAngles[value3].x * 0.5;
        float value6 = sin(product8);
        float value7 = cos(product8);
        float product9 = value6 * 0.0;
        float sum3 = product5 * value7 - sum * value6;

        sum4 = value6 * product5 + (sum * value7 + (sum1 * product9 - sum2 * product9));

        float product10 = product9 * product5;

        sum5 = product10 + (sum1 * value7 + (sum2 * value6 - sum * product9));
        sum6 = product10 + (sum2 * value7 + (sum * product9 - sum1 * value6));
        sum9 = sum3 * product12 + (sum5 * sum7.y - sum6 * sum7.x);

        float2 product14 = sum3 * sum7;

        sum8 = product14.y + (sum4 * sum7.x - sum5 * product12);
        sum10 = product14.x + (sum6 * product12 - sum4 * sum7.y);

        float3 sum17 = g_instance.m_row0.w * input.tangent0
            + (g_instance.m_row0.yzx * input.tangent0.zxy - input.tangent0.yzx * g_instance.m_row0.zxy);

        sum18 = (g_instance.m_row0.xyz * sum17.yzx - sum17 * g_instance.m_row0.yzx) * 2.0 + input.tangent0.zxy;
        value8 = (sum6 * sum9 - sum4 * sum8) * 2.0 + sum7.x;
    }
    else
    {
        value8 = sum7.x;
    }

    float value9;

    if (UseHighQuality)
    {
        value9 = (sum4 * sum10 - sum5 * sum9) * 2.0 + sum7.y;
    }
    else
    {
        value9 = sum7.y;
    }

    if (UseHighQuality)
    {
        product12 += (sum5 * sum8 - sum6 * sum10) * 2.0;
    }

    float sum14 = value8 + transformed.x;
    float sum15 = value9 + transformed.y;
    float sum16 = product12 + transformed.z;
    float4 transformed1 = mul(float4(float3(sum14, sum15, sum16), 1.0), g_projMat);
    float3 transformed2 = mul(float4(float3(sum14, sum15, sum16), 1.0), g_invViewMat).xyz;
    float4 factor = saturate((transformed2.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value12 = max(factor.yw, factor.xz);
    float3 sum21 = transformed2 - g_cameraPos.xyz;
    float value13 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value12.y, value12.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - transformed2.y * 0.001)
        * g_fogParams.m_scatterStartEnabled.w) : 0.0;
    float dotProduct = dot(sum21, sum21);
    float product17 = (0.001 < abs(sum21.y) ? sum21.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product17)) * g_fogParamsView.x / product17;
    float value14 = rsqrt(dotProduct);
    float blended1 = lerp(1.0
        - min(exp2(-(max(dotProduct * value14 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0),
        1.0, value13);
    float sum22 = 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y;
    float3 product18 = blended1 * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;

    output.sv_position0 = transformed1;
    output.texcoord0 = float2(transformed1.w, g_instance.m_row2.w);

    if (UseHighQuality)
    {
        output.texcoord2 = sum18.yzx;
    }
    else
    {
        output.texcoord2 = 0.0;
        output.texcoord3 = 0.0;
    }

    if (UseHighQuality)
    {
        output.texcoord3 = normalize(sum20.zxy * sum18 - sum18.zxy * sum20);
    }

    output.texcoord5 = transformed2;
    output.texcoord6 = float4(condition ? product18 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product18, condition ? sum22 * g_localFogForwardParams.w : sum22);

    return output;
}

PS_OUTPUT fxo_entry9(VS_OUTPUT_2 input, uniform bool UseAlpha, uniform bool UseHighQuality)
{
    PS_OUTPUT output;
    float3 direction = normalize(input.texcoord4);
    float4 product = direction.yzzx * direction.xyzz;
    float dotProduct = dot(g_sh9[4], product);
    float dotProduct1 = dot(g_sh9[5], product);
    float3 product1 = g_sh9[6].xyz * (direction.x * direction.x - direction.y * direction.y);
    float sum = product1.x + dot(g_sh9[3], product);
    float4 diffuseMapSample = tex2D(speedTreeDiffuseSampler, input.texcoord1.xy);
    float3 product2 = pow(diffuseMapSample.xyz, g_gammaCorrection.x) * input.texcoord1.z;
    float product3 = max(product1.y + dotProduct + (dot(g_sh9[1].wyz, direction) + g_sh9[1].x), 0.0001)
        * g_sunLight.m_ambientTint.y * product2.y;
    float product4 = max(product1.z + dotProduct1 + (dot(g_sh9[2].wyz, direction) + g_sh9[2].x), 0.0001)
        * g_sunLight.m_ambientTint.z * product2.z;
    float3 direction1 = normalize(g_cameraPos.xyz - input.texcoord5);
    float dotProduct2 = dot(direction1, direction);
    float factor = saturate(dot(direction, -g_sunLight.m_dir));
    float value = exp2(factor * (factor * -5.55473 - 6.98316));
    float dotProduct3 = dot(-g_sunLight.m_dir, normalize(direction1 - g_sunLight.m_dir));
    float4 normalMapSample = tex2D(speedTreeNormalSampler, input.texcoord1.xy);
    float sum1 = 1.0 - normalMapSample.w * normalMapSample.w;
    float factor1 = saturate(tex2Dlod(g_EnvBRDFLutSampler, float4(float2(sum1, abs(dotProduct2)), 0.0, 0.0)).z);
    float sum2 = (sum1 * sum1 + max(0.3 - abs(normalMapSample.w) * 1.3, 0.0)) * (dotProduct3 * dotProduct3) * 2.5 - 1.0;
    float sum3 = sum2 * exp2(abs(dotProduct2) * (abs(dotProduct2) * -5.55473 - 6.98316)) + 1.0;
    float3 product5 = (sum2 * value + 1.0) * sum3 * factor * 0.3183099 * product2
        * (g_HDRParams.y * g_sunLight.m_color.xyz);
    float sum4 = max(sum + (dot(g_sh9[0].wyz, direction) + g_sh9[0].x), 0.0001) * g_sunLight.m_ambientTint.x
        * product2.x * factor1 + product5.x;

    output.sv_target0 = float4(sum4 * input.texcoord6.w + input.texcoord6.x, (product3 * factor1 + product5.y)
        * input.texcoord6.w + input.texcoord6.y, (product4 * factor1 + product5.z) * input.texcoord6.w
        + input.texcoord6.z, max(g_instance.m_row3.y, UseAlpha ? 0.5 : 0.0) * diffuseMapSample.w);

    return output;
}

VS_OUTPUT_1 fxo_entry10(VS_INPUT_2 input, uniform bool UseHighQuality)
{
    VS_OUTPUT_1 output;
    uint value2 = uint(input.texcoord2.y);
    float product11 = g_instance.m_row1.w * 7.0;
    float product12 = product11 * g_leafUnitSquare[value2].z * input.texcoord1.z;
    float4 product13 = product11 * (input.binormal0.xyxy + g_leafUnitSquare[value2].xyxy) * input.texcoord1.zwzw
        * g_billboardCameraRotation;
    float2 sum7 = product13.yw + product13.xz;
    float3 product15 = input.position0.xyz * g_instance.m_row2.xyz;
    float3 sum11 = g_instance.m_row0.w * product15
        + (g_instance.m_row0.yzx * product15.zxy - product15.yzx * g_instance.m_row0.zxy);
    float3 sum12 = (g_instance.m_row0.xyz * sum11.yzx - sum11 * g_instance.m_row0.yzx) * 2.0 + product15.zxy;
    float2 sum13 = input.texcoord0.zw + g_instance.m_row3.x;
    float2 value10 = frac(sum13);
    float2 product16 = value10 * g_instance.m_row3.w;
    int2 value11 = int2((sum13 - value10 * g_instance.m_row3.w) * 0.3);
    float3 blended = lerp(sum12, sum12.x * g_windMatrices[value11.x][2].zxy
        + (sum12.y * g_windMatrices[value11.x][0].zxy + sum12.z * g_windMatrices[value11.x][1].zxy), product16.x);
    float3 transformed = mul(float4(lerp(blended.yzx, blended.x * g_windMatrices[value11.y][2].xyz
        + (blended.y * g_windMatrices[value11.y][0].xyz + blended.z * g_windMatrices[value11.y][1].xyz), product16.y)
        + g_instance.m_row1.xyz, 1.0), g_viewMat).xyz;

    output.texcoord0 = float3(input.texcoord0.xy, g_instance.m_row3.z);

    float sum6, sum8, sum4, sum9, sum10, sum5, value8;

    if (UseHighQuality)
    {
        float product = input.texcoord1.y * 0.5;
        float value = sin(product);
        float value1 = cos(product);
        uint value3 = uint(input.texcoord2.x);
        float product1 = value * 0.0;
        float product2 = (input.texcoord1.x - g_leafAngleScalars.y * g_leafAngles[value3].y) * 0.5;
        float value4 = sin(product2);
        float value5 = cos(product2);
        float product3 = product1 * value5;
        float product4 = value4 * 0.0;
        float product5 = value1 * value5;
        float product6 = product1 * product4;
        float product7 = product4 * value1;
        float sum = product7 + (value * value4 + product3);
        float sum1 = product7 + (product6 + value * value5);
        float sum2 = value4 * value1 + (product6 + product3);
        float product8 = g_leafAngleScalars.x * g_leafAngles[value3].x * 0.5;
        float value6 = sin(product8);
        float value7 = cos(product8);
        float product9 = value6 * 0.0;
        float sum3 = product5 * value7 - sum * value6;

        sum4 = value6 * product5 + (sum * value7 + (sum1 * product9 - sum2 * product9));

        float product10 = product9 * product5;

        sum5 = product10 + (sum1 * value7 + (sum2 * value6 - sum * product9));
        sum6 = product10 + (sum2 * value7 + (sum * product9 - sum1 * value6));
        sum9 = sum3 * product12 + (sum5 * sum7.y - sum6 * sum7.x);

        float2 product14 = sum3 * sum7;

        sum8 = product14.y + (sum4 * sum7.x - sum5 * product12);
        sum10 = product14.x + (sum6 * product12 - sum4 * sum7.y);
        value8 = (sum6 * sum9 - sum4 * sum8) * 2.0 + sum7.x;
    }
    else
    {
        value8 = sum7.x;
    }

    float value9;

    if (UseHighQuality)
    {
        value9 = (sum4 * sum10 - sum5 * sum9) * 2.0 + sum7.y;
    }
    else
    {
        value9 = sum7.y;
    }

    if (UseHighQuality)
    {
        product12 += (sum5 * sum8 - sum6 * sum10) * 2.0;
    }

    output.sv_position0 = mul(float4(float3(value8 + transformed.x, value9 + transformed.y, product12 + transformed.z),
        1.0), g_projMat);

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

VS_OUTPUT_3 fxo_entry12(VS_INPUT_3 input)
{
    VS_OUTPUT_3 output;

    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = g_cameraDirsWS[uint(input.position0.z)].xyz
        - ((g_cameraDirsWS[2].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.x
        + (g_cameraDirsWS[1].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.y);
    output.texcoord1 = input.texcoord0;

    return output;
}

PS_OUTPUT fxo_entry13(VS_OUTPUT_3 input)
{
    PS_OUTPUT output;

    output.sv_target0 = tex2D(g_srcMapSampler, min(1.0 - g_srcMapDRRParams.zw, input.texcoord1) * g_srcMapDRRParams.xy);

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
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable);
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
            ColorWriteMask0 = (g_useAlpha) ? ALL : RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry4(g_useHighQuality);
        PixelShader = compile ps_4_0 fxo_entry5(g_useAlpha, g_useHighQuality);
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
            ColorWriteMask0 = (g_useAlpha) ? ALL : RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry4(g_useHighQuality);
        PixelShader = compile ps_4_0 fxo_entry5(g_useAlpha, g_useHighQuality);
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
            ColorWriteMask0 = (g_useAlpha) ? ALL : RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry8(g_useHighQuality);
        PixelShader = compile ps_4_0 fxo_entry9(g_useAlpha, g_useHighQuality);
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
        VertexShader = compile vs_4_0 fxo_entry10(g_useHighQuality);
        PixelShader = compile ps_4_0 fxo_entry11();
    }
}

technique UPSAMPLE_RT
{
    pass Pass_0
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
            DepthFunc = ALWAYS;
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
        VertexShader = compile vs_4_0 fxo_entry12();
        PixelShader = compile ps_4_0 fxo_entry13();
    }
}

