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

struct DebugDrawCommand
{
    float4 position;
    float4 userData0;
    uint packedColor;
    uint shapeId;
    uint emitterId;
    uint outline;
    uint2 rotation;
    float outlineScale;
    float _alignment;
};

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
StructuredBuffer<DebugDrawCommand> g_debugDrawCommandsStatic;
RWBuffer g_gpuDebugIndirectArgs;
RWStructuredBuffer g_debugDrawCommands;

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    uint2 texcoord3 : TEXCOORD3;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    uint sv_vertexid0 : SV_VertexID0;
};

static const int fxo_table0_0[18] = {
    0, 2, 1, 2, 3, 1, 5, 4, 1, 1, 4, 0, 0, 4, 6, 0, 6, 2
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    uint value = input.sv_vertexid0 / 18u;
    float3 position = g_debugDrawCommandsStatic[value].position.xyz;
    float4 userData0 = g_debugDrawCommandsStatic[value].userData0;
    uint shapeId = g_debugDrawCommandsStatic[value].shapeId;
    bool3 condition = 0.0 < g_cameraPos.xyz - position;
    int value1 = ((((condition.z ? -1 : 0) & 1) << 1)
        | (int(((condition.x ? 0xffffffffu : 0u) & 1u)
        | (((((condition.y ? 0xffffffffu : 0u) & 1u) << 2) | 0u) & 0xfffffffeu))
        & 0xfffffffdu)) ^ fxo_table0_0[input.sv_vertexid0 % 18u];
    bool condition1 = shapeId == 0u;
    float3 value2;

    if (condition1)
    {
        value2 = max(userData0.x, max(userData0.z, userData0.y));
    }
    else if (shapeId == 1u)
    {
        value2 = max(userData0.x, max(userData0.z, userData0.y)) * 1.4;
    }
    else if (shapeId == 2u)
    {
        value2 = max(userData0.y, max(userData0.w, userData0.z));
    }
    else if (shapeId == 3u)
    {
        value2 = userData0.w;
    }
    else if (shapeId == 4u)
    {
        value2 = abs(userData0.xyz - position) * 0.5 + userData0.w * 0.55;
    }
    else
    {
        value2 = 0.0;
    }

    float3 value5;

    if (condition1)
    {
        value5 = 0.0;
    }
    else if (shapeId == 1u)
    {
        value5 = 0.0;
    }
    else if (shapeId == 2u)
    {
        float value3 = f16tof32(((asuint(userData0.x) & 2047u) << 4) | 0u);
        uint2 value4 = asuint(userData0.x) >> uint2(7u, 17u) & uint2(32752u, 32736u);

        value5 = float3(userData0.y * (value3 * 2.0 - 1.0) * 0.5, userData0.y * (f16tof32(value4) * 2.0 - 1.0) * 0.5);
    }
    else if (shapeId == 3u)
    {
        value5 = 0.0;
    }
    else if (shapeId == 4u)
    {
        value5 = (userData0.xyz - position) * 0.5;
    }
    else
    {
        value5 = 0.0;
    }

    float sum = position.x + ((float(uint(value1 & 1)) * 2.0 - 1.0) * value2.x * 1.05 + value5.x);
    float sum1 = position.y + ((float(uint(value1) >> 2u) * 2.0 - 1.0) * value2.y * 1.05 + value5.y);
    float sum2 = position.z + ((float(uint(value1) >> 1u & 1u) * 2.0 - 1.0) * value2.z * 1.05 + value5.z);

    output.sv_position0 = mul(float4(float3(sum, sum1, sum2), 1.0), g_viewProjMat);
    output.texcoord0 = float3(sum, sum1, sum2);
    output.texcoord1 = 0.0;
    output.texcoord2 = 0.0;
    output.texcoord3 = uint2(value, shapeId);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float3 position = g_debugDrawCommandsStatic[input.texcoord3.x].position.xyz;
    float4 userData0 = g_debugDrawCommandsStatic[input.texcoord3.x].userData0;
    uint packedColor = g_debugDrawCommandsStatic[input.texcoord3.x].packedColor;
    uint shapeId = g_debugDrawCommandsStatic[input.texcoord3.x].shapeId;
    uint outline = g_debugDrawCommandsStatic[input.texcoord3.x].outline;
    uint2 rotation = g_debugDrawCommandsStatic[input.texcoord3.x].rotation;
    float outlineScale = g_debugDrawCommandsStatic[input.texcoord3.x].outlineScale;
    float3 direction = normalize(input.texcoord0 - g_cameraPos.xyz);
    float product = float(packedColor >> 24u) * 0.003921569;
    float2 value = float2(packedColor >> uint2(16u, 8u) & 255u);
    float value27, value28;

    if (shapeId == 0u)
    {
        bool2 condition = rotation != 0u;
        bool condition1 = condition.y && condition.x;
        float2 value1 = condition1 ? f16tof32(rotation & 65535u) : 0.0;
        float2 value2 = condition1 ? f16tof32(rotation >> 16u) : float2(0.0, 1.0);
        float3 sum = g_cameraPos.xyz - position;
        float2 product1 = direction.yz * -value1.yx;
        float2 product2 = -value1 * direction.yx;
        float3 product3 = value2.y * direction;
        float sum1 = product3.y + (product2.y - product1.y);
        float sum2 = product3.z + (product2.x - direction.x * -value2.x);
        float sum3 = product3.x + (-value2.x * direction.z - product1.x);
        float sum4 = (-value2.x * sum2 - -value1.y * sum1) * 2.0 + direction.x;
        float sum5 = (-value1.y * sum3 - -value1.x * sum2) * 2.0 + direction.y;
        float sum6 = (-value1.x * sum1 - -value2.x * sum3) * 2.0 + direction.z;
        float2 product4 = -value1 * sum.zy;
        float2 product5 = -value1 * sum.yx;
        float3 product6 = value2.y * sum;
        float sum7 = product6.y + (product5.y - product4.x);
        float sum8 = product6.z + (product5.x - -value2.x * sum.x);
        float sum9 = product6.x + (-value2.x * sum.z - product4.y);
        float sum10 = (-value2.x * sum8 - -value1.y * sum7) * 2.0 + sum.x;
        float sum11 = (-value1.y * sum9 - -value1.x * sum8) * 2.0 + sum.y;
        float sum12 = (-value1.x * sum7 - -value2.x * sum9) * 2.0 + sum.z;
        float sum13 = min(dot(float3(sum10, sum11, sum12), float3(sum10, sum11, sum12)) * 0.000025, 1.0) * 0.49 + 0.01;
        float3 value3 = max(sum13, userData0.xyz * userData0.xyz);
        float ratio = sum4 / value3.x;
        float ratio1 = sum5 / value3.y;
        float ratio2 = sum6 / value3.z;
        float dotProduct = dot(float3(sum4, sum5, sum6), float3(ratio, ratio1, ratio2));
        float dotProduct1 = dot(float3(sum10, sum11, sum12), float3(ratio, ratio1, ratio2));
        float sum14 = dotProduct1 * dotProduct1 - dotProduct
            * (dot(float3(sum10, sum11, sum12), float3(sum10 / value3.x, sum11 / value3.y, sum12 / value3.z)) - 1.0);
        float3 product7 = userData0.xyz * outlineScale;
        float3 value4 = max(sum13, product7 * product7);
        float ratio3 = sum4 / value4.x;
        float ratio4 = sum5 / value4.y;
        float ratio5 = sum6 / value4.z;
        float dotProduct2 = dot(float3(sum4, sum5, sum6), float3(ratio3, ratio4, ratio5));
        float dotProduct3 = dot(float3(sum10, sum11, sum12), float3(ratio3, ratio4, ratio5));
        float sum15 = dotProduct3 * dotProduct3 - dotProduct2
            * (dot(float3(sum10, sum11, sum12), float3(sum10 / value4.x, sum11 / value4.y, sum12 / value4.z)) - 1.0);
        float value5 = sqrt(sum15);
        bool condition2 = sum14 < 0.0 ? false : 0.0 < (-dotProduct1 - sqrt(sum14)) / dotProduct;

        value27 = condition2 ? 1.0 : 0.0;
        value28 = ((-dotProduct3 - value5) / dotProduct2 < 0.0 || sum15 < 0.0) && condition2 ? 1.0 : 0.0;
    }
    else if (shapeId == 1u)
    {
        bool2 condition3 = rotation != 0u;
        bool condition4 = condition3.y && condition3.x;
        float2 value6 = condition4 ? f16tof32(rotation & 65535u) : 0.0;
        float2 value7 = condition4 ? f16tof32(rotation >> 16u) : float2(0.0, 1.0);
        float3 sum16 = g_cameraPos.xyz - position;
        float2 product8 = direction.yz * -value6.yx;
        float2 product9 = -value6 * direction.yx;
        float3 product10 = value7.y * direction;
        float sum17 = product10.y + (product9.y - product8.y);
        float sum18 = product10.z + (product9.x - direction.x * -value7.x);
        float sum19 = product10.x + (-value7.x * direction.z - product8.x);
        float sum20 = (-value7.x * sum18 - -value6.y * sum17) * 2.0 + direction.x;
        float sum21 = (-value6.y * sum19 - -value6.x * sum18) * 2.0 + direction.y;
        float sum22 = (-value6.x * sum17 - -value7.x * sum19) * 2.0 + direction.z;
        float2 product11 = -value6 * sum16.zy;
        float2 product12 = -value6 * sum16.yx;
        float3 product13 = value7.y * sum16;
        float sum23 = product13.y + (product12.y - product11.x);
        float sum24 = product13.z + (product12.x - -value7.x * sum16.x);
        float sum25 = product13.x + (-value7.x * sum16.z - product11.y);
        float sum26 = (-value7.x * sum24 - -value6.y * sum23) * 2.0 + sum16.x;
        float sum27 = (-value6.y * sum25 - -value6.x * sum24) * 2.0 + sum16.y;
        float sum28 = (-value6.x * sum23 - -value7.x * sum25) * 2.0 + sum16.z;
        float sum29 = position.x + sum26;
        float sum30 = position.y + sum27;
        float sum31 = position.z + sum28;
        float ratio6 = 1.0 / sum20;
        float ratio7 = 1.0 / sum21;
        float ratio8 = 1.0 / sum22;
        float product14 = sum26 * ratio6;
        float product15 = userData0.x * abs(ratio6);
        float value8 = max(-ratio8 * sum28 - userData0.z * abs(ratio8),
            max(-ratio7 * sum27 - userData0.y * abs(ratio7), -ratio6 * sum26 - product15));
        float value9 = min(abs(ratio8) * userData0.z - sum28 * ratio8,
            min(abs(ratio7) * userData0.y - sum27 * ratio7, abs(ratio6) * userData0.x - product14));
        bool condition5 = value9 < value8 || value9 < 0.0;
        float value10 = condition5 ? -1.0 : value8;
        float value11 = condition5 ? -1.0 : value9;
        float3 product16 = userData0.xyz * outlineScale;
        float value12 = product16.x < abs(sum20 * value10 + sum29 - position.x) ? 1.0 : 0.0;
        float value13 = product16.y < abs(sum21 * value10 + sum30 - position.y) ? 1.0 : 0.0;
        float value14 = product16.z < abs(sum22 * value10 + sum31 - position.z) ? 1.0 : 0.0;
        float value15 = product16.x < abs(sum20 * value11 + sum29 - position.x) ? 1.0 : 0.0;
        float value16 = product16.y < abs(sum21 * value11 + sum30 - position.y) ? 1.0 : 0.0;
        float value17 = product16.z < abs(sum22 * value11 + sum31 - position.z) ? 1.0 : 0.0;
        float sum32 = 1.0 - (1.0 - value13 * value14) * (1.0 - value12 * value13) * (1.0 - value14 * value12);
        float sum33 = 1.0 - value15 * value16;
        float sum34 = 1.0 - value16 * value17;
        bool condition6 = 0.0 < value10;

        value27 = condition6 ? 1.0 : 0.0;
        value28 = 0.0 < sum32 - sum34 * sum33 * (1.0 - value17 * value15) + 1.0 && condition6 ? 1.0 : 0.0;
    }
    else if (shapeId == 2u)
    {
        bool2 condition7 = rotation != 0u;
        bool condition8 = condition7.y && condition7.x;
        float2 value18 = condition8 ? f16tof32(rotation & 65535u) : 0.0;
        float2 value19 = condition8 ? f16tof32(rotation >> 16u) : float2(0.0, 1.0);
        float3 sum35 = g_cameraPos.xyz - position;
        float2 product17 = direction.yz * -value18.yx;
        float2 product18 = -value18 * direction.yx;
        float3 product19 = value19.y * direction;
        float sum36 = product19.y + (product18.y - product17.y);
        float sum37 = product19.z + (product18.x - direction.x * -value19.x);
        float sum38 = product19.x + (-value19.x * direction.z - product17.x);
        float sum39 = (-value19.x * sum37 - -value18.y * sum36) * 2.0 + direction.x;
        float sum40 = (-value18.y * sum38 - -value18.x * sum37) * 2.0 + direction.y;
        float sum41 = (-value18.x * sum36 - -value19.x * sum38) * 2.0 + direction.z;
        float2 product20 = -value18 * sum35.zy;
        float2 product21 = -value18 * sum35.yx;
        float3 product22 = value19.y * sum35;
        float sum42 = product22.y + (product21.y - product20.x);
        float sum43 = product22.z + (product21.x - -value19.x * sum35.x);
        float sum44 = product22.x + (-value19.x * sum35.z - product20.y);
        float sum45 = (-value19.x * sum43 - -value18.y * sum42) * 2.0 + sum35.x + 0.0;
        float sum46 = (-value18.y * sum44 - -value18.x * sum43) * 2.0 + sum35.y + userData0.y * 0.5;
        float sum47 = (-value18.x * sum42 - -value19.x * sum44) * 2.0 + sum35.z + 0.0;
        float sum48 = sum46 - userData0.y;
        bool condition9 = sum46 < 0.0;
        float product23 = sum46 * sum40;
        float sum49 = sum45 * sum40 - sum46 * sum39;
        float sum50 = sum46 * sum40 - product23;
        float sum51 = sum47 * sum40 - sum46 * sum41;
        float dotProduct4 = dot(float3(sum49, sum50, sum51), float3(sum49, sum50, sum51));
        float product24 = sum40 * sum40;
        float2 product25 = userData0.zw * userData0.zw * product24;
        float ratio9 = -sum46 / sum40;
        float product26 = (sum45 + -0.0) * sum40;
        float sum52 = product26 - sum48 * sum39;
        float sum53 = sum48 * sum40 - sum48 * sum40;
        float product27 = (sum47 + -0.0) * sum40;
        float sum54 = product27 - sum48 * sum41;
        float value20;

        if (!(condition9 ? dotProduct4 < product25.x
            : dot(float3(sum52, sum53, sum54), float3(sum52, sum53, sum54)) < product25.y && userData0.y < sum46))
        {
            float dotProduct5 = dot(float3(sum45, sum46, sum47), float3(sum45, sum46, sum47));
            float sum55 = userData0.z - userData0.w;
            float product28 = userData0.y * userData0.y;
            float sum56 = sum55 * sum55 + product28;
            float sum57 = product28 - product24 * sum56;
            float product29 = userData0.y * sum55;
            float sum58 = userData0.z * (sum40 * product29)
                + (product28 * dot(float3(sum39, sum40, sum41), float3(sum45, sum46, sum47)) - sum56 * product23);
            float product30 = sum46 * sum46;
            float sum59 = sum58 * sum58
                - (userData0.z * (dot(product29.xx, sum46.xx) - product28 * userData0.z)
                + (product28 * dotProduct5 - sum56 * product30)) * sum57;
            float ratio10 = (-sum58 - sqrt(sum59)) / sum57;
            float sum60 = ratio10 * sum40 + sum46;

            value20 = sum59 < 0.0 ? -1.0 : sum60 < userData0.y && 0.0 < sum60 ? ratio10 : -1.0;
        }
        else
        {
            value20 = condition9 ? ratio9 : -sum48 / sum40;
        }

        float3 product31 = userData0.yzw * outlineScale;
        float sum61 = sum46 - product31.x;
        float2 product32 = product24 * (product31.yz * product31.yz);
        float sum62 = product26 - sum39 * sum61;
        float sum63 = sum61 * sum40 - sum40 * sum61;
        float sum64 = product27 - sum41 * sum61;
        float value21;

        if (!(condition9 ? dotProduct4 < product32.x : product31.x < sum46
            && dot(float3(sum62, sum63, sum64), float3(sum62, sum63, sum64)) < product32.y))
        {
            float dotProduct6 = dot(float3(sum45, sum46, sum47), float3(sum45, sum46, sum47));
            float sum65 = userData0.z * outlineScale - product31.z;
            float product33 = product31.x * product31.x;
            float sum66 = sum65 * sum65 + product33;
            float sum67 = product33 - product24 * sum66;
            float product34 = product31.x * sum65;
            float sum68 = product31.y * (sum40 * product34)
                + (product33 * dot(float3(sum39, sum40, sum41), float3(sum45, sum46, sum47)) - sum66 * product23);
            float product35 = sum46 * sum46;
            float sum69 = sum68 * sum68 - sum67
                * (product31.y * (dot(product34.xx, sum46.xx) - product33 * product31.y)
                + (product33 * dotProduct6 - sum66 * product35));
            float ratio11 = (-sum68 - sqrt(sum69)) / sum67;
            float sum70 = ratio11 * sum40 + sum46;

            value21 = sum69 < 0.0 ? -1.0 : sum70 < product31.x && 0.0 < sum70 ? ratio11 : -1.0;
        }
        else
        {
            value21 = condition9 ? ratio9 : -sum61 / sum40;
        }

        bool condition10 = 0.0 < value20;

        value27 = condition10 ? 1.0 : 0.0;
        value28 = condition10 && 0.0 >= value21 ? 1.0 : 0.0;
    }
    else if (shapeId == 3u)
    {
        bool2 condition11 = rotation != 0u;
        bool condition12 = condition11.y && condition11.x;
        float2 value22 = condition12 ? f16tof32(rotation & 65535u) : 0.0;
        float2 value23 = condition12 ? f16tof32(rotation >> 16u) : float2(0.0, 1.0);
        float3 sum71 = g_cameraPos.xyz - position;
        float2 product36 = direction.yz * -value22.yx;
        float2 product37 = -value22 * direction.yx;
        float3 product38 = value23.y * direction;
        float sum72 = product38.y + (product37.y - product36.y);
        float sum73 = product38.z + (product37.x - direction.x * -value23.x);
        float sum74 = product38.x + (-value23.x * direction.z - product36.x);
        float sum75 = (-value23.x * sum73 - -value22.y * sum72) * 2.0 + direction.x;
        float sum76 = (-value22.y * sum74 - -value22.x * sum73) * 2.0 + direction.y;
        float sum77 = (-value22.x * sum72 - -value23.x * sum74) * 2.0 + direction.z;
        float2 product39 = -value22 * sum71.zy;
        float2 product40 = -value22 * sum71.yx;
        float3 product41 = value23.y * sum71;
        float sum78 = product41.y + (product40.y - product39.x);
        float sum79 = product41.z + (product40.x - -value23.x * sum71.x);
        float sum80 = product41.x + (-value23.x * sum71.z - product39.y);
        float sum81 = position.x + ((-value23.x * sum79 - -value22.y * sum78) * 2.0 + sum71.x);
        float sum82 = position.y + ((-value22.y * sum80 - -value22.x * sum79) * 2.0 + sum71.y);
        float sum83 = position.z + ((-value22.x * sum78 - -value23.x * sum80) * 2.0 + sum71.z);
        float dotProduct7 = dot(userData0.xyz, float3(sum75, sum76, sum77));
        float value24 = abs(dotProduct7) >= 0.00001
            ? dot(float3(position.x - sum81, position.y - sum82, position.z - sum83), userData0.xyz) / dotProduct7
            : -1.0;
        float sum84 = sum75 * value24 + sum81 - position.x;
        float sum85 = sum76 * value24 + sum82 - position.y;
        float sum86 = sum77 * value24 + sum83 - position.z;
        float dotProduct8 = dot(float3(sum84, sum85, sum86), float3(sum84, sum85, sum86));
        bool condition13 = value24 >= 0.0;
        float product42 = userData0.w * outlineScale;
        bool condition14 = condition13 && userData0.w * userData0.w >= dotProduct8;

        value27 = condition14 ? 1.0 : 0.0;
        value28 = (condition13 ? !(product42 * product42 >= dotProduct8) : true) && condition14 ? 1.0 : 0.0;
    }
    else if (shapeId == 4u)
    {
        float product43 = userData0.w * outlineScale;
        float3 sum87 = userData0.xyz - position;
        float dotProduct9 = dot(sum87, sum87);
        float3 direction1 = normalize(sum87);
        float3 sum88 = g_cameraPos.xyz - position;
        float dotProduct10 = dot(sum87, direction);
        float dotProduct11 = dot(sum87, sum88);
        float sum89 = dotProduct9 - dotProduct10 * dotProduct10;
        float sum90 = dotProduct9 * dot(sum88, direction) - dotProduct10 * dotProduct11;
        float sum91 = sum90 * sum90 - sum89
            * (dotProduct9 * dot(sum88, sum88) - dotProduct11 * dotProduct11 - userData0.w * userData0.w * dotProduct9);
        bool condition15 = sum91 >= 0.0;
        float value25 = sqrt(sum91);
        float ratio12 = (-sum90 - value25) / sum89;
        float sum92 = ratio12 * dotProduct10 + dotProduct11;
        bool condition16 = 0.0 < sum92;
        bool condition17 = sum92 < dotProduct9;
        float ratio13 = ((sum92 < 0.0 ? 0.0 : dotProduct9) - dotProduct11) / dotProduct10;
        float3 sum93 = direction1 * product43 + position;
        float sum94 = userData0.w - userData0.w * outlineScale;
        float3 sum95 = userData0.xyz - direction1 * product43 - sum93;
        float3 sum96 = g_cameraPos.xyz - sum93;
        float dotProduct12 = dot(sum95, sum95);
        float dotProduct13 = dot(sum95, direction);
        float dotProduct14 = dot(sum95, sum96);
        float sum97 = dotProduct12 - dotProduct13 * dotProduct13;
        float sum98 = dotProduct12 * dot(sum96, direction) - dotProduct13 * dotProduct14;
        float sum99 = sum98 * sum98
            - (dotProduct12 * dot(sum96, sum96) - dotProduct14 * dotProduct14 - sum94 * sum94 * dotProduct12) * sum97;
        bool condition18 = sum99 >= 0.0;
        float value26 = sqrt(sum99);
        float ratio14 = (-value26 - sum98) / sum97;
        float sum100 = ratio14 * dotProduct13 + dotProduct14;
        bool condition19 = sum100 < dotProduct12 && 0.0 < sum100;
        float ratio15 = ((sum100 < 0.0 ? 0.0 : dotProduct12) - dotProduct14) / dotProduct13;
        float sum101 = sum97 * ratio15 + sum98;
        bool condition20 = 0.0 < (condition16 && condition17 ? ratio12 : abs(sum89 * ratio13 + sum90) < value25
            ? ratio13 : -1.0) && condition15;

        value27 = condition20 ? 1.0 : 0.0;
        value28 = (condition18 ? (condition19 ? ratio14 : abs(sum101) < value26 ? ratio15 : -1.0) < 0.0 : true)
            && condition20 ? 1.0 : 0.0;
    }
    else
    {
        value27 = 0.0;
        value28 = 0.0;
    }

    bool condition21 = outline != 0u && 0.0 != value28 || outline == 0u && 0.0 != value27;

    output.sv_target0 = float4(condition21 ? product : 0.0, condition21 ? value * 0.003921569 : 0.0, condition21
        ? float(packedColor & 255u) * 0.003921569 : 0.0);

    return output;
}

technique DEBUG_SHAPES_DRAWER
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
            CullMode = NONE;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = (g_writeGBufferVelocity) ? ALL : NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1();
    }
}

