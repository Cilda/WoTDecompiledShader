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
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
float g_baseRadius < bool exposed = true; string name = "Model Radius"; float4 range = {0, 100, 0.1, 2}; > = 0.5;
float g_fadeMinMultiplier < bool exposed = true; string name = "Fade Start Multiplier"; float4 range = {-10, 0.99, 0.01, 2}; >;
float4 g_maskColor < bool exposed = true; string name = "Mask Color"; string control = "ColorPicker"; > = float4(0.0, 0.0, 0.0, 1.0);
float4 g_intersectionVolumetricParam < bool exposed = true; string xyName = "Intersection + Volumetric"; string zName = "Density"; string wName = "Density Fade"; float4 xyrange = {0, 2, 0.01, 2}; float4 zrange = {1, 5, 0.01, 2}; float4 wrange = {-10, 0.99, 0.01, 2}; > = float4(0.25, 0.75, 1.5, 0.0);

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
selection int g_textureMode < bool exposed = true; string name = "Texture Usage Mode"; string control = "ComboBox"; string values = "('None',0);
('Alpha Mask', 1);
('Texture Mask', 2); "; > = 0 : [0, 1, 2];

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
Texture2D g_maskTexture < bool exposed = true; string name = "Mask Map"; >;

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

sampler g_maskTextureSampler = sampler_state
{
    Texture = g_maskTexture;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    float4 factor = saturate((transformed.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value = max(factor.yw, factor.xz);
    float3 sum = transformed - g_cameraPos.xyz;
    float value1 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value.y, value.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - transformed.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        : 0.0;
    float dotProduct = dot(sum, sum);
    float product = (0.001 < abs(sum.y) ? sum.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
    float value2 = rsqrt(dotProduct);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct * value2 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0,
        value1);
    float sum1 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    float3 product1 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    bool condition = 0.0 != g_localFogForwardEnable.x;

    output.sv_position0 = mul(float4(transformed, 1.0), g_jitteredViewProjMat);
    output.texcoord0 = float3(length(g_world[0].xyz), length(g_world[1].xyz), length(g_world[2].xyz));
    output.texcoord1 = float4(condition ? product1 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product1, condition ? sum1 * g_localFogForwardParams.w : sum1);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform int TextureMode)
{
    PS_OUTPUT output;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float4 transformed = mul(float4(float3(product / g_DRRParams.xy - g_TAAParams.xy, 1.0
        / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(product, 0.0, 0.0)).x)), 1.0), g_worldReconstructionMat);
    float3 sum = transformed.xyz / transformed.w - g_cameraPos.xyz;
    float vectorLength = length(sum);
    float3 direction = normalize(sum);
    float3 sum1 = g_cameraPos.xyz - g_world[3].xyz;
    float dotProduct = dot(sum1, direction);
    float sum2 = dotProduct * 2.0;
    float product1 = input.texcoord0.x * g_baseRadius;
    float sum3 = sum2 * sum2 - (dot(sum1, sum1) - product1 * product1) * 4.0;
    float value = sqrt(sum3);
    bool condition = 0.0 < sum3;
    float product2 = -dotProduct * 2.0;
    float value1 = max((product2 - value) * 0.5, 0.0);
    float product3 = (product2 + value) * 0.5;
    float product10 = product1 * product1;
    float sum5, value2, sum32;
    float3 sum4, product5;

    if (TextureMode != 0)
    {
        value2 = min(product3, vectorLength);
        sum4 = direction * value1 + g_cameraPos.xyz;
        product5 = input.texcoord0 * input.texcoord0 * g_baseRadius;
    }
    else
    {
        float value3 = min(vectorLength, product3);

        sum5 = value3 - value1;
        sum32 = product1 * 2.0;
        value2 = lerp(value1, value3, 0.5);
    }

    float3 sum6 = direction * value2 + g_cameraPos.xyz;
    float4 maskTextureSample, maskTextureSample1, maskTextureSample2, maskTextureSample3, maskTextureSample4,
        maskTextureSample5, maskTextureSample6, maskTextureSample7, maskTextureSample8, maskTextureSample9,
        maskTextureSample10, maskTextureSample11, maskTextureSample13, maskTextureSample14, maskTextureSample15,
        maskTextureSample16, maskTextureSample17, maskTextureSample18, maskTextureSample19;

    if (TextureMode != 0)
    {
        float vectorLength1 = length(sum6 - sum4);
        float4 product4 = vectorLength1 * float4(0.025, 0.075, 0.125, 0.175);
        float3 sum7 = direction * product4.x + sum4 - g_world[3].xyz;
        float dotProduct1 = dot(g_world[2].xyz, sum7);
        float3 sum8 = direction * product4.y + sum4 - g_world[3].xyz;
        float ratio = dot(g_world[1].xyz, sum8) / product5.y;
        float value4 = sqrt(1.0 - ratio * ratio);
        float ratio1 = dot(g_world[0].xyz, sum8) / product5.x / value4;

        maskTextureSample = tex2D(g_maskTextureSampler,
            float2(ratio1 * 0.5 + 0.5, 0.5 - dot(g_world[2].xyz, sum8) / product5.z / value4 * 0.5));

        float3 sum9 = direction * product4.z + sum4 - g_world[3].xyz;
        float ratio2 = dot(g_world[1].xyz, sum9) / product5.y;
        float value5 = sqrt(1.0 - ratio2 * ratio2);
        float ratio3 = dot(g_world[0].xyz, sum9) / product5.x / value5;

        maskTextureSample1 = tex2D(g_maskTextureSampler,
            float2(ratio3 * 0.5 + 0.5, 0.5 - dot(g_world[2].xyz, sum9) / product5.z / value5 * 0.5));

        float3 sum10 = direction * product4.w + sum4 - g_world[3].xyz;
        float ratio4 = dot(g_world[1].xyz, sum10) / product5.y;
        float value6 = sqrt(1.0 - ratio4 * ratio4);
        float ratio5 = dot(g_world[0].xyz, sum10) / product5.x / value6;

        maskTextureSample2 = tex2D(g_maskTextureSampler,
            float2(ratio5 * 0.5 + 0.5, 0.5 - dot(g_world[2].xyz, sum10) / product5.z / value6 * 0.5));

        float4 product6 = vectorLength1 * float4(0.22500001, 0.275, 0.32500002, 0.375);
        float3 sum11 = direction * product6.x + sum4 - g_world[3].xyz;
        float ratio6 = dot(g_world[1].xyz, sum11) / product5.y;
        float value7 = sqrt(1.0 - ratio6 * ratio6);
        float ratio7 = dot(g_world[0].xyz, sum11) / product5.x / value7;

        maskTextureSample3 = tex2D(g_maskTextureSampler,
            float2(ratio7 * 0.5 + 0.5, 0.5 - dot(g_world[2].xyz, sum11) / product5.z / value7 * 0.5));

        float3 sum12 = direction * product6.y + sum4 - g_world[3].xyz;
        float ratio8 = dot(g_world[1].xyz, sum12) / product5.y;
        float value8 = sqrt(1.0 - ratio8 * ratio8);
        float ratio9 = dot(g_world[0].xyz, sum12) / product5.x / value8;

        maskTextureSample4 = tex2D(g_maskTextureSampler,
            float2(ratio9 * 0.5 + 0.5, 0.5 - dot(g_world[2].xyz, sum12) / product5.z / value8 * 0.5));

        float3 sum13 = direction * product6.z + sum4 - g_world[3].xyz;
        float ratio10 = dot(g_world[1].xyz, sum13) / product5.y;
        float value9 = sqrt(1.0 - ratio10 * ratio10);
        float ratio11 = dot(g_world[0].xyz, sum13) / product5.x / value9;

        maskTextureSample5 = tex2D(g_maskTextureSampler,
            float2(ratio11 * 0.5 + 0.5, 0.5 - dot(g_world[2].xyz, sum13) / product5.z / value9 * 0.5));

        float3 sum14 = direction * product6.w + sum4 - g_world[3].xyz;
        float ratio12 = dot(g_world[1].xyz, sum14) / product5.y;
        float value10 = sqrt(1.0 - ratio12 * ratio12);
        float ratio13 = dot(g_world[0].xyz, sum14) / product5.x / value10;

        maskTextureSample6 = tex2D(g_maskTextureSampler,
            float2(ratio13 * 0.5 + 0.5, 0.5 - dot(g_world[2].xyz, sum14) / product5.z / value10 * 0.5));

        float4 product7 = vectorLength1 * float4(0.425, 0.475, 0.52500004, 0.575);
        float3 sum15 = direction * product7.x + sum4 - g_world[3].xyz;
        float ratio14 = dot(g_world[1].xyz, sum15) / product5.y;
        float value11 = sqrt(1.0 - ratio14 * ratio14);
        float ratio15 = dot(g_world[0].xyz, sum15) / product5.x / value11;

        maskTextureSample7 = tex2D(g_maskTextureSampler,
            float2(ratio15 * 0.5 + 0.5, 0.5 - dot(g_world[2].xyz, sum15) / product5.z / value11 * 0.5));

        float3 sum16 = direction * product7.y + sum4 - g_world[3].xyz;
        float ratio16 = dot(g_world[1].xyz, sum16) / product5.y;
        float value12 = sqrt(1.0 - ratio16 * ratio16);
        float ratio17 = dot(g_world[0].xyz, sum16) / product5.x / value12;

        maskTextureSample8 = tex2D(g_maskTextureSampler,
            float2(ratio17 * 0.5 + 0.5, 0.5 - dot(g_world[2].xyz, sum16) / product5.z / value12 * 0.5));

        float3 sum17 = direction * product7.z + sum4 - g_world[3].xyz;
        float ratio18 = dot(g_world[1].xyz, sum17) / product5.y;
        float value13 = sqrt(1.0 - ratio18 * ratio18);
        float ratio19 = dot(g_world[0].xyz, sum17) / product5.x / value13;

        maskTextureSample9 = tex2D(g_maskTextureSampler,
            float2(ratio19 * 0.5 + 0.5, 0.5 - dot(g_world[2].xyz, sum17) / product5.z / value13 * 0.5));

        float3 sum18 = direction * product7.w + sum4 - g_world[3].xyz;
        float ratio20 = dot(g_world[1].xyz, sum18) / product5.y;
        float value14 = sqrt(1.0 - ratio20 * ratio20);
        float ratio21 = dot(g_world[0].xyz, sum18) / product5.x / value14;

        maskTextureSample10 = tex2D(g_maskTextureSampler,
            float2(ratio21 * 0.5 + 0.5, 0.5 - dot(g_world[2].xyz, sum18) / product5.z / value14 * 0.5));

        float4 product8 = vectorLength1 * float4(0.625, 0.675, 0.725, 0.77500004);
        float3 sum19 = direction * product8.x + sum4 - g_world[3].xyz;
        float ratio22 = dot(g_world[1].xyz, sum19) / product5.y;
        float value15 = sqrt(1.0 - ratio22 * ratio22);
        float ratio23 = dot(g_world[0].xyz, sum19) / product5.x / value15;

        maskTextureSample11 = tex2D(g_maskTextureSampler,
            float2(ratio23 * 0.5 + 0.5, 0.5 - dot(g_world[2].xyz, sum19) / product5.z / value15 * 0.5));

        float3 sum21 = direction * product8.z + sum4 - g_world[3].xyz;
        float ratio26 = dot(g_world[1].xyz, sum21) / product5.y;
        float value17 = sqrt(1.0 - ratio26 * ratio26);
        float ratio27 = dot(g_world[0].xyz, sum21) / product5.x / value17;

        maskTextureSample13 = tex2D(g_maskTextureSampler,
            float2(ratio27 * 0.5 + 0.5, 0.5 - dot(g_world[2].xyz, sum21) / product5.z / value17 * 0.5));

        float3 sum22 = direction * product8.w + sum4 - g_world[3].xyz;
        float ratio28 = dot(g_world[1].xyz, sum22) / product5.y;
        float value18 = sqrt(1.0 - ratio28 * ratio28);
        float ratio29 = dot(g_world[0].xyz, sum22) / product5.x / value18;

        maskTextureSample14 = tex2D(g_maskTextureSampler,
            float2(ratio29 * 0.5 + 0.5, 0.5 - dot(g_world[2].xyz, sum22) / product5.z / value18 * 0.5));

        float4 product9 = vectorLength1 * float4(0.825, 0.875, 0.925, 0.975);
        float3 sum23 = direction * product9.x + sum4 - g_world[3].xyz;
        float ratio30 = dot(g_world[1].xyz, sum23) / product5.y;
        float value19 = sqrt(1.0 - ratio30 * ratio30);
        float ratio31 = dot(g_world[0].xyz, sum23) / product5.x / value19;

        maskTextureSample15 = tex2D(g_maskTextureSampler,
            float2(ratio31 * 0.5 + 0.5, 0.5 - dot(g_world[2].xyz, sum23) / product5.z / value19 * 0.5));

        float3 sum24 = direction * product9.y + sum4 - g_world[3].xyz;
        float ratio32 = dot(g_world[1].xyz, sum24) / product5.y;
        float value20 = sqrt(1.0 - ratio32 * ratio32);
        float ratio33 = dot(g_world[0].xyz, sum24) / product5.x / value20;

        maskTextureSample16 = tex2D(g_maskTextureSampler,
            float2(ratio33 * 0.5 + 0.5, 0.5 - dot(g_world[2].xyz, sum24) / product5.z / value20 * 0.5));

        float3 sum25 = direction * product9.z + sum4 - g_world[3].xyz;
        float ratio34 = dot(g_world[1].xyz, sum25) / product5.y;
        float value21 = sqrt(1.0 - ratio34 * ratio34);
        float ratio35 = dot(g_world[0].xyz, sum25) / product5.x / value21;

        maskTextureSample17 = tex2D(g_maskTextureSampler,
            float2(ratio35 * 0.5 + 0.5, 0.5 - dot(g_world[2].xyz, sum25) / product5.z / value21 * 0.5));

        float3 sum26 = direction * product9.w + sum4 - g_world[3].xyz;
        float ratio36 = dot(g_world[1].xyz, sum26) / product5.y;
        float value22 = sqrt(1.0 - ratio36 * ratio36);
        float ratio37 = dot(g_world[0].xyz, sum26) / product5.x / value22;

        maskTextureSample18 = tex2D(g_maskTextureSampler,
            float2(ratio37 * 0.5 + 0.5, 0.5 - dot(g_world[2].xyz, sum26) / product5.z / value22 * 0.5));

        float ratio38 = dot(g_world[0].xyz, sum7) / product5.x;
        float ratio39 = dot(g_world[1].xyz, sum7) / product5.y;
        float value23 = sqrt(1.0 - ratio39 * ratio39);

        maskTextureSample19 = tex2D(g_maskTextureSampler,
            float2(ratio38 / value23 * 0.5 + 0.5, 0.5 - dotProduct1 / product5.z / value23 * 0.5));
        sum6 = direction * product8.y + sum4;
    }

    float3 sum20 = sum6 - g_world[3].xyz;
    float product11, value24;
    float3 power;

    if (TextureMode != 0)
    {
        float ratio24 = dot(g_world[1].xyz, sum20) / product5.y;
        float value16 = sqrt(1.0 - ratio24 * ratio24);
        float ratio25 = dot(g_world[0].xyz, sum20) / product5.x / value16;
        float4 maskTextureSample12 = tex2D(g_maskTextureSampler,
            float2(ratio25 * 0.5 + 0.5, 0.5 - dot(g_world[2].xyz, sum20) / product5.z / value16 * 0.5));
        float3 value25;

        if (condition)
        {
            float3 sum27 = direction * lerp(value1, value2, 0.5) + g_cameraPos.xyz - g_world[3].xyz;
            float factor = saturate(1.0 / (product1 * product1 - product10 * g_intersectionVolumetricParam.w)
                * (dot(sum27, sum27) - g_intersectionVolumetricParam.w * product10));
            float sum28 = maskTextureSample5.x
                + (maskTextureSample4.x + (maskTextureSample3.x
                + (maskTextureSample2.x + (maskTextureSample19.x + maskTextureSample.x + maskTextureSample1.x))));
            float sum30 = maskTextureSample12.x
                + (maskTextureSample11.x
                + (maskTextureSample10.x
                + (maskTextureSample9.x + (maskTextureSample8.x
                + (maskTextureSample7.x + (maskTextureSample6.x + sum28))))));

            product11 = (maskTextureSample18.x
                + (maskTextureSample17.x
                + (maskTextureSample16.x
                + (maskTextureSample15.x + (maskTextureSample14.x + (maskTextureSample13.x + sum30)))))) * 0.05;

            if (TextureMode == 2)
            {
                float3 sum29 = maskTextureSample5.yzw
                    + (maskTextureSample4.yzw
                    + (maskTextureSample3.yzw
                    + (maskTextureSample2.yzw
                    + (maskTextureSample1.yzw + (maskTextureSample19.yzw + maskTextureSample.yzw)))));
                float3 sum31 = maskTextureSample12.yzw
                    + (maskTextureSample11.yzw
                    + (maskTextureSample10.yzw
                    + (maskTextureSample9.yzw
                    + (maskTextureSample8.yzw + (maskTextureSample7.yzw + (maskTextureSample6.yzw + sum29))))));
                float3 product12 = (maskTextureSample18.yzw
                    + (maskTextureSample17.yzw
                    + (maskTextureSample16.yzw
                    + (maskTextureSample15.yzw + (maskTextureSample14.yzw + (maskTextureSample13.yzw + sum31))))))
                    * 0.05;

                value25 = float3(product11, product12.xy);
                product11 = product12.z;
            }

            value24 = (g_intersectionVolumetricParam.z - (3.0 - factor * 2.0) * (factor * factor)) * (value2 - value1)
                / (product1 * 2.0);
        }
        else
        {
            product11 = 1.0;

            if (TextureMode == 2)
            {
                value25 = g_maskColor.xyz;
            }

            value24 = 0.0;
        }

        if (TextureMode == 2)
        {
            power = pow(value25 * (value24 * product11), g_gammaCorrection.x);
        }
    }

    float value26;

    if (TextureMode != 2)
    {
        value26 = g_maskColor.x;
    }
    else
    {
        value26 = power.x;
    }

    float2 value27;

    if (TextureMode != 2)
    {
        value27 = g_maskColor.yz;
    }
    else
    {
        value27 = power.yz;
    }

    float value28;

    if (TextureMode == 0)
    {
        float factor1 = saturate(1.0 / (product1 * product1 - product10 * g_intersectionVolumetricParam.w)
            * (dot(sum20, sum20) - g_intersectionVolumetricParam.w * product10));

        value28 = (condition ? (g_intersectionVolumetricParam.z - (3.0 - factor1 * 2.0) * (factor1 * factor1)) * sum5
            / sum32 : 0.0) * g_intersectionVolumetricParam.y;
    }
    else
    {
        value28 = value24 * (product11 * g_intersectionVolumetricParam.y);
    }

    output.sv_target0 = float4(value26 * input.texcoord1.w + input.texcoord1.x, value27 * input.texcoord1.w
        + input.texcoord1.yz, saturate(value28 * g_maskColor.w));

    return output;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; bool skinned = false; bool instanced = false; bool dualUV = false; >
{
    pass Main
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
            CullMode = CW;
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
        PixelShader = compile ps_4_0 fxo_entry1(g_textureMode);
    }
}

