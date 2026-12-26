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

struct IA2VS_DecalInstancingStream
{
    float4 row0;
    float4 row1;
    float4 row2;
    float4 row3;
    float4 row4;
    float4 row5;
    float4 customField0;
    float4 customField1;
};

struct AFCascade
{
    float4x4 textureMatrix;
    float4x4 cullMatrix;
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

ubuffer DecalInstancingBuffer
{
    IA2VS_DecalInstancingStream g_decalInstancingStream[16];
};

ubuffer VTConstants
{
    float4x4 g_vtFrustum0IndirectionTexMat;
    float4x4 g_vtFrustum1IndirectionTexMat;
    float4 g_vtFrustum0Params;
    float4 g_vtFrustum1Params;
    float4 g_vtAtlas0Params;
    float4 g_vtAtlas1Params;
    float4 g_vtAtlas2Params;
    float4 g_vtSlowCacheAtlas0Params;
    float4 g_vtSlowCacheAtlas1Params;
    float4 g_vtSlowCacheAtlas2Params;
    float4 g_vtParams;
    float4 g_vtSpaceSize;
};

ubuffer ActionFieldConstants
{
    AFCascade g_afCascade0[3];
    AFCascade g_afCascade1[3];
    AFCascade g_afCascade2[3];
    AFCascade g_afCascade3[3];
    AFCascade g_afCascadeHistory0[3];
    AFCascade g_afCascadeHistory1[3];
    AFCascade g_afCascadeHistory2[3];
    AFCascade g_afCascadeHistory3[3];
    float g_afElementsMask[11];
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
float g_depthMipSkip;
float4 g_texSourceDRRParams;
float4 g_texObjKindDRRParams;
float4 g_depthTextureDRRParams;
float4 g_afAtlasTexture0DRRParams;
float4 g_afAtlasTexture1DRRParams;
float4 g_afAtlasTexture2DRRParams;
float4 g_afAtlasTexture3DRRParams;
float4 g_afAtlasTexturePrevFrame0DRRParams;
float4 g_afAtlasTexturePrevFrame1DRRParams;
float4 g_afAtlasTexturePrevFrame2DRRParams;
float4 g_afAtlasTexturePrevFrame3DRRParams;
float4x4 g_vtHeightMapFrustum0IndirectionTexMat;
float4 g_vtHeightMapFrustum0Params;
float4 g_vtHeightMapAtlas0Params;
float4 g_vtDisplacementFadeParams;
float4 g_vtHeightMapFrustum0IndirectionTextureDRRParams;
float4 g_tessZoomThresholdAndScale = float4(0.0, -0.03, 0.3, 0.2);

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
selection int g_anisotropy = 1 : [1, 2, 4, 8, 16];
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];
selection bool g_isRenderingVirtualTexture = false : [true, false];
selection bool g_cameraIsInsideDecal = false : [true, false];
selection bool g_useStencil = true : [true, false];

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
Texture2D g_map1;
Texture2D g_map2;
Texture2D g_map3;
Texture2D g_map4;
Texture2D g_texSource;
Texture2D g_texObjKind;
Texture2D g_depthTexture;
Texture2D g_vtAtlas0Texture;
Texture2D g_vtAtlas1Texture;
Texture2D g_vtAtlas2Texture;
Texture2D g_vtSlowCacheAtlas0Texture;
Texture2D g_vtSlowCacheAtlas1Texture;
Texture2D g_vtSlowCacheAtlas2Texture;
Texture2D g_vtFrustum0IndirectionTexture;
Texture2D g_vtFrustum1IndirectionTexture;
Texture2D g_afAtlasTexture0;
Texture2D g_afAtlasTexture1;
Texture2D g_afAtlasTexture2;
Texture2D g_afAtlasTexture3;
Texture2D g_afAtlasTexturePrevFrame0;
Texture2D g_afAtlasTexturePrevFrame1;
Texture2D g_afAtlasTexturePrevFrame2;
Texture2D g_afAtlasTexturePrevFrame3;
Texture2D g_vtHeightMapAtlas0Texture;
Texture2D g_vtHeightMapFrustum0IndirectionTexture;

SamplerState SS_FILTER_POINT_ADDRESS_CLAMP_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler g_bitwiseLUTMapSmlSampler = sampler_state
{
    Texture = g_bitwiseLUTMap;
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

sampler g_depthSampler = sampler_state
{
    Texture = g_depthTexture;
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

sampler g_atlasMap1SmlSampler = sampler_state
{
    Texture = g_map1;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_anisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
    float4 texcoord8 : TEXCOORD8;
    float4 texcoord9 : TEXCOORD9;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float texcoord2 : TEXCOORD2;
};

struct VS_INPUT
{
    float3 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
    uint normal0 : NORMAL0;
    float texcoord4 : TEXCOORD4;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
    float texcoord4 : TEXCOORD4;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    uint value = uint(input.texcoord4);
    float row0 = g_decalInstancingStream[value].row0.w;
    int value1 = (0.0 < row0 ? 1 : 0) + (row0 < 0.0 ? -1 : 0);
    float3 row01 = g_decalInstancingStream[value].row0.xyz;
    float3 product = float(value1) * sqrt(1.0 - min(dot(row01, row01), 1.0)) * row01;
    float2 product1 = row01.xy * row01.yz;
    float2 sum = product1 - product.zx;
    float2 sum1 = sum * 2.0;
    float product2 = row01.x * row01.z;
    float sum2 = product2 + product.y;
    float sum3 = sum2 * 2.0;
    float row2 = g_decalInstancingStream[value].row2.x;
    float product5 = sum1.x * row2;
    float product6 = sum3 * row2;
    float3 row1 = g_decalInstancingStream[value].row1.xyz;
    float2 sum5 = product1 + product.zx;
    float sum6 = product2 - product.y;
    float sum7 = sum6 * 2.0;
    float2 sum8 = sum5 * 2.0;
    float row21 = g_decalInstancingStream[value].row2.y;
    float product7 = sum8.x * row21;
    float product8 = sum1.y * row21;
    float3 product3 = row01 * row01;
    float2 sum4 = 1.0 - (row01.xy * row01.xy + product3.z) * 2.0;
    float product4 = sum4.y * row2;
    float product9 = sum4.x * row21;
    float sum9 = 1.0 - (product3.y + product3.x) * 2.0;
    float row22 = g_decalInstancingStream[value].row2.z;
    float ratio = 1.0 / row22;
    float ratio1 = 2.0 / row2;
    float ratio2 = 2.0 / row21;
    float4 row4 = g_decalInstancingStream[value].row4;
    float4 value2 = floor(row4);
    float2 blended = lerp(value2.zw * 0.003921569, value2.xy * 0.003921569, input.texcoord0.y);
    output.sv_position0 = mul(float4(float3(dot(float4(input.position0, 1.0),
        float4(product4, product7, sum7 * row22, row1.x)),
        dot(float4(input.position0, 1.0), float4(product5, product9, sum8.y * row22, row1.y)),
        dot(float4(input.position0, 1.0), float4(product6, product8, sum9 * row22, row1.z))), 1.0), g_viewProjMat);
    output.texcoord0 = float4(ratio1 * sum4.y, ratio2 * sum8.x, ratio * sum7, g_decalInstancingStream[value].row1.w);
    output.texcoord1 = float4(ratio1 * sum1.x, ratio2 * sum4.x, ratio * sum8.y, g_decalInstancingStream[value].row2.w);
    output.texcoord2 = float4(ratio1 * sum3, ratio2 * sum1.y, ratio * sum9,
        saturate(lerp(blended.y, blended.x, input.texcoord0.x)) * 0.999 + floor(abs(row0)));
    output.texcoord3 = float4(ratio1 * -dot(float3(sum4.y, sum1.x, sum3), row1), ratio2
        * -dot(float3(sum8.x, sum4.x, sum1.y), row1),
        dot(float2(-dot(float3(sum7, sum8.y, sum9), row1), 1.0), float2(ratio, 0.5)), 0.0);
    output.texcoord4 = g_decalInstancingStream[value].row3;
    output.texcoord5 = (row4 - value2) * 2.004008;
    output.texcoord6 = float4(0.0, 0.0, row2, row21);
    output.texcoord7 = float4(sum4.y, sum1.x, sum3, 1.0);
    output.texcoord8 = float4(-sum7, -sum8.y, -sum9, 0.0);
    output.texcoord9 = 0.0;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool IsRenderingVirtualTexture)
{
    PS_OUTPUT output;
    float2 product1 = input.sv_position0.xy * g_screen.zw;
    float2 sum8 = input.texcoord4.zw + input.texcoord4.xy;
    float product6 = frac(input.texcoord2.w) * 1.001001;
    output.sv_target1 = 0.0;
    float2 product5;
    float3 ratio, ratio1;
    if (!IsRenderingVirtualTexture)
    {
        float4 product = (input.sv_position0.xyxy + float4(1.0, 0.0, 0.0, 1.0)) * g_screen.zwzw;
        float4 sum = product / g_DRRParams.xyxy - g_TAAParams.xyxy;
        float value = trunc(g_depthMipSkip);
        float4 transformed = mul(float4(float3(sum.xy, 1.0
            / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(product.xy, 0.0, value)).x)), 1.0),
            g_worldReconstructionMat);
        ratio = transformed.xyz / transformed.w;
        float4 transformed1 = mul(float4(float3(product1 / g_DRRParams.xy - g_TAAParams.xy, 1.0
            / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(product1, 0.0, value)).x)), 1.0),
            g_worldReconstructionMat);
        ratio1 = transformed1.xyz / transformed1.w;
        float4 transformed3 = mul(float4(float3(sum.zw, 1.0
            / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(product.zw, 0.0, value)).x)), 1.0),
            g_worldReconstructionMat);
        float3 ratio3 = transformed3.xyz / transformed3.w;
        product5 = (ratio3.x * input.texcoord0.xy
            + (ratio3.y * input.texcoord1.xy + (ratio3.z * input.texcoord2.xy + input.texcoord3.xy)))
            * float2(0.5, -0.5);
    }
    else
    {
        float4 transformed2 = mul(float4(float3(product1 * float2(2.0, -2.0) + float2(-1.0, 1.0),
            tex2Dlod(g_depthSampler, float4(product1, 0.0, 0.0)).x), 1.0), g_invViewProjMat);
        ratio1 = transformed2.xyz / transformed2.w;
        ratio = ratio1;
    }
    float2 sum1 = ratio1.x * input.texcoord0.xz
        + (ratio1.y * input.texcoord1.xz + (ratio1.z * input.texcoord2.xz + input.texcoord3.xz));
    float factor = saturate(sum1.y * 2.0);
    float sum2 = sum1.x * 0.5 + 0.5;
    float product2 = (ratio.x * input.texcoord0.y
        + (ratio.y * input.texcoord1.y + (ratio.z * input.texcoord2.y + input.texcoord3.y))) * -0.5;
    float value1;
    if (IsRenderingVirtualTexture)
    {
        value1 = product2;
    }
    else
    {
        value1 = (ratio1.x * input.texcoord0.y
            + (ratio1.y * input.texcoord1.y + (ratio1.z * input.texcoord2.y + input.texcoord3.y))) * -0.5;
    }
    float2 blended = lerp(input.texcoord5.xy, input.texcoord5.zw, sum2);
    float sum3 = 1.0 - blended.x - blended.y;
    float ratio2 = (value1 + 0.5 - blended.x) / sum3;
    float product3 = sum2 * input.texcoord0.w;
    float product4 = ratio2 * input.texcoord1.w;
    float sum4 = sum2 * input.texcoord4.z + input.texcoord4.x;
    float sum5 = ratio2 * input.texcoord4.w + input.texcoord4.y;
    float value6 = max(sum4, input.texcoord4.x);
    float value7 = max(sum5, input.texcoord4.y);
    float value8;
    if (IsRenderingVirtualTexture)
    {
        value8 = min(sum8.x, value6);
    }
    else
    {
        value8 = min(value6, sum8.x);
    }
    float value9;
    if (IsRenderingVirtualTexture)
    {
        value9 = min(sum8.y, value7);
    }
    else
    {
        value9 = min(value7, sum8.y);
    }
    float sum9 = value8 - sum4;
    float sum10 = value9 - sum5;
    float value10 = ratio2 - ratio2 * ratio2 < 0.0 ? 0.0 : 1.0;
    float sum6, value2, sum7;
    if (IsRenderingVirtualTexture)
    {
        sum6 = product3 * input.texcoord4.z + input.texcoord4.x;
        sum7 = product4 * input.texcoord4.w + input.texcoord4.y;
        value2 = ddx(sum6);
    }
    else
    {
        value2 = input.texcoord0.w
            * (((ratio.x * input.texcoord0.x
            + (ratio.y * input.texcoord1.x + (ratio.z * input.texcoord2.x + input.texcoord3.x))) * 0.5 + 0.5 - sum2)
            * abs(input.texcoord6.x));
    }
    float value3;
    if (IsRenderingVirtualTexture)
    {
        value3 = ddx(sum7);
    }
    else
    {
        value3 = input.texcoord1.w * (((product2 - blended.x + 0.5) / sum3 - ratio2) * abs(input.texcoord6.y));
    }
    float value4;
    if (IsRenderingVirtualTexture)
    {
        value4 = ddy(sum6);
    }
    else
    {
        value4 = input.texcoord0.w * ((product5.x + 0.5 - sum2) * abs(input.texcoord6.x));
    }
    float value5;
    if (IsRenderingVirtualTexture)
    {
        value5 = ddy(sum7);
    }
    else
    {
        value5 = input.texcoord1.w * (((product5.y - blended.x + 0.5) / sum3 - ratio2) * abs(input.texcoord6.y));
    }
    float4 map1Sample = tex2Dgrad(g_atlasMap1SmlSampler,
        float2(frac(product3) * input.texcoord4.z + input.texcoord4.x, frac(product4) * input.texcoord4.w
        + input.texcoord4.y), float2(value2, value3), float2(value4, value5));
    output.sv_target0 = float4(map1Sample.xyz, product6
        * (value10 * ((dot(float2(sum9, sum10), float2(sum9, sum10)) != 0.0 ? 0.0 : 1.0) * (factor * map1Sample.w))));
    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT output;
    uint value = uint(input.texcoord4);
    float row0 = g_decalInstancingStream[value].row0.w;
    int value1 = (0.0 < row0 ? 1 : 0) + (row0 < 0.0 ? -1 : 0);
    float3 row01 = g_decalInstancingStream[value].row0.xyz;
    float3 product = float(value1) * sqrt(1.0 - min(dot(row01, row01), 1.0)) * row01;
    float2 product1 = row01.xy * row01.yz;
    float2 sum = product1 - product.zx;
    float2 sum1 = sum * 2.0;
    float product2 = row01.x * row01.z;
    float sum2 = product2 + product.y;
    float sum3 = sum2 * 2.0;
    float row2 = g_decalInstancingStream[value].row2.x;
    float product4 = sum3 * row2;
    float product6 = sum1.x * row2;
    float3 row1 = g_decalInstancingStream[value].row1.xyz;
    float sum5 = product2 - product.y;
    float2 sum6 = product1 + product.zx;
    float2 sum7 = sum6 * 2.0;
    float sum8 = sum5 * 2.0;
    float3 product3 = row01 * row01;
    float2 sum4 = 1.0 - (row01.xy * row01.xy + product3.z) * 2.0;
    float product5 = sum4.y * row2;
    float sum9 = 1.0 - (product3.y + product3.x) * 2.0;
    float row21 = g_decalInstancingStream[value].row2.z;
    float product7 = sum7.y * row21;
    float product8 = sum9 * row21;
    float product9 = sum8 * row21;
    float row22 = g_decalInstancingStream[value].row2.y;
    float ratio = 1.0 / row21;
    float ratio1 = 2.0 / row2;
    float ratio2 = 2.0 / row22;
    float4 row4 = g_decalInstancingStream[value].row4;
    float4 value2 = floor(row4);
    float2 blended = lerp(value2.zw * 0.003921569, value2.xy * 0.003921569, input.texcoord0.y);
    output.sv_position0 = mul(float4(float3(dot(float4(input.position0, 1.0),
        float4(product5, sum7.x * row22, product9, row1.x)),
        dot(float4(input.position0, 1.0), float4(product6, sum4.x * row22, product7, row1.y)),
        dot(float4(input.position0, 1.0), float4(product4, sum1.y * row22, product8, row1.z))), 1.0), g_viewProjMat);
    output.texcoord0 = float4(ratio1 * sum4.y, ratio2 * sum7.x, sum8 * ratio, g_decalInstancingStream[value].row1.w);
    output.texcoord1 = float4(ratio1 * sum1.x, ratio2 * sum4.x, sum7.y * ratio, g_decalInstancingStream[value].row2.w);
    output.texcoord2 = float4(ratio1 * sum3, ratio2 * sum1.y, sum9 * ratio,
        saturate(lerp(blended.y, blended.x, input.texcoord0.x)) * 0.999 + floor(abs(row0)));
    output.texcoord3 = float4(ratio1 * -dot(float3(sum4.y, sum1.x, sum3), row1), ratio2
        * -dot(float3(sum7.x, sum4.x, sum1.y), row1),
        dot(float2(-dot(float3(sum8, sum7.y, sum9), row1), 1.0), float2(ratio, 0.5)), 0.0);
    output.texcoord4 = g_decalInstancingStream[value].row3;
    output.texcoord5 = (row4 - value2) * 2.004008;
    output.texcoord6 = float4(g_decalInstancingStream[value].row5.zw * g_decalInstancingStream[value].row5.xy, row2,
        row22);
    output.texcoord7 = float4(0.0, 0.0, 0.0, 1.0);
    output.texcoord8 = 0.0;
    output.texcoord9 = float4(g_decalInstancingStream[value].customField0.yx,
        saturate(g_decalInstancingStream[value].customField1.zw) * 0.999
        + floor(999.0 * g_decalInstancingStream[value].customField1.xy));
    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input, uniform bool IsRenderingVirtualTexture)
{
    PS_OUTPUT output;
    float2 product1 = input.sv_position0.xy * g_screen.zw;
    float2 value3 = frac(input.texcoord9.zw);
    float product4 = -value3.y * 1.001001;
    float sum3 = product4 + 1.0;
    float2 value4 = floor(input.texcoord9.zw);
    float2 product5 = value3 * 1.001001;
    float product6 = value4.x * 0.001001001;
    float2 value6 = float2((0.0 < input.texcoord6.xy ? 1 : 0) + (input.texcoord6.xy < 0.0 ? -1 : 0));
    float2 sum4 = 0.5 - value6 * 0.5;
    float product7 = frac(input.texcoord2.w) * 1.001001;
    output.sv_target1 = 0.0;
    float value14;
    float3 ratio, value2, ratio1;
    float4 transformed1;
    if (!IsRenderingVirtualTexture)
    {
        float4 product = (input.sv_position0.xyxy + float4(1.0, 0.0, 0.0, 1.0)) * g_screen.zwzw;
        float4 sum = product / g_DRRParams.xyxy - g_TAAParams.xyxy;
        float value = trunc(g_depthMipSkip);
        float4 transformed = mul(float4(float3(sum.xy, 1.0
            / abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product.xy, value).x)), 1.0),
            g_worldReconstructionMat);
        ratio = transformed.xyz / transformed.w;
        float value1 = ceil(g_texObjKind.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1, 0.0).w * 255.0);
        transformed1 = mul(float4(float3(product1 / g_DRRParams.xy - g_TAAParams.xy, 1.0
            / abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1, value).x)), 1.0),
            g_worldReconstructionMat);
        float4 transformed3 = mul(float4(float3(sum.zw, 1.0
            / abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product.zw, value).x)), 1.0),
            g_worldReconstructionMat);
        ratio1 = transformed3.xyz / transformed3.w;
        float value12 = value1 >= 128.0 ? value1 - 128.0 : value1;
        float value13 = value12 >= 64.0 ? value12 - 64.0 : value12;
        value14 = value13 >= 32.0 ? value13 - 32.0 : value13;
    }
    else
    {
        float4 transformed2 = mul(float4(float3(product1 * float2(2.0, -2.0) + float2(-1.0, 1.0),
            tex2Dlod(g_depthSampler, float4(product1, 0.0, 0.0)).x), 1.0), g_invViewProjMat);
        value2 = transformed2.xyz / transformed2.w;
    }
    if (!IsRenderingVirtualTexture)
    {
        value2 = transformed1.xyz / transformed1.w;
    }
    float3 sum1 = value2.x * input.texcoord0.xyz
        + (value2.y * input.texcoord1.xyz + (value2.z * input.texcoord2.xyz + input.texcoord3.xyz));
    float2 sum2 = sum1.xy * float2(0.5, -0.5) + 0.5;
    float factor = saturate(sum1.z * 2.0);
    float value5 = product5.y >= sum2.y ? lerp(product6, value3.x * 1.001001, sum2.y / product5.y)
        : lerp(product5.x, value4.y * 0.001001001, (product4 + sum2.y) / sum3);
    float sum5 = value6.x * (sum2.x * input.texcoord0.w + input.texcoord9.x) + sum4.x;
    float sum6 = value6.y * (sum2.y * input.texcoord1.w + input.texcoord9.y) + sum4.y;
    float2 sum9 = sum2 * input.texcoord4.zw + input.texcoord4.xy;
    float2 sum10 = min(max(sum9, input.texcoord4.xy), input.texcoord4.zw + input.texcoord4.xy) - sum9;
    float value11 = dot(sum10, sum10) != 0.0 ? 0.0 : 1.0;
    float2 blended = lerp(input.texcoord5.xy, input.texcoord5.zw, sum2.x);
    float ratio2 = (sum2.y - blended.x) / (1.0 - blended.x - blended.y);
    bool condition = ratio2 - ratio2 * ratio2 < 0.0;
    float value15;
    if (IsRenderingVirtualTexture)
    {
        value15 = 0.14285715;
    }
    else
    {
        value15 = (value14 - float(int(value14) / 8) * 8.0) * 0.14285715;
    }
    float4 bitwiseLUTMapSample = tex2Dlod(g_bitwiseLUTMapSmlSampler,
        float4(float2(floor(input.texcoord2.w) * 0.003921569, value15), 0.0, 0.0));
    float sum8, value7, sum7;
    float2 product2, product3;
    if (!IsRenderingVirtualTexture)
    {
        product2 = ((ratio.x * input.texcoord0.xy
            + (ratio.y * input.texcoord1.xy + (ratio.z * input.texcoord2.xy + input.texcoord3.xy))) * float2(0.5, -0.5)
            + 0.5 - sum2) * abs(input.texcoord6.xy);
        product3 = ((ratio1.x * input.texcoord0.xy
            + (ratio1.y * input.texcoord1.xy + (ratio1.z * input.texcoord2.xy + input.texcoord3.xy)))
            * float2(0.5, -0.5) + 0.5 - sum2) * abs(input.texcoord6.xy);
    }
    else
    {
        sum7 = sum5 * input.texcoord4.z + input.texcoord4.x;
        sum8 = sum6 * input.texcoord4.w + input.texcoord4.y;
        value7 = ddx(sum7);
    }
    float value8;
    if (!IsRenderingVirtualTexture)
    {
        value7 = input.texcoord0.w * product2.x;
    }
    else
    {
        value8 = ddx(sum8);
    }
    float value9;
    if (!IsRenderingVirtualTexture)
    {
        value8 = input.texcoord1.w * product2.y;
    }
    else
    {
        value9 = ddy(sum7);
    }
    float value10;
    if (!IsRenderingVirtualTexture)
    {
        value9 = input.texcoord0.w * product3.x;
    }
    else
    {
        value10 = ddy(sum8);
    }
    if (!IsRenderingVirtualTexture)
    {
        value10 = input.texcoord1.w * product3.y;
    }
    float4 map1Sample = tex2Dgrad(g_atlasMap1SmlSampler,
        float2(frac(sum5) * input.texcoord4.z + input.texcoord4.x, frac(sum6) * input.texcoord4.w + input.texcoord4.y),
        float2(value7, value8), float2(value9, value10));
    output.sv_target0 = float4(map1Sample.xyz, product7
        * ((condition ? 0.0 : 1.0) * (value11 * (factor * (value5 * map1Sample.w)))) * bitwiseLUTMapSample.x);
    return output;
}

VS_OUTPUT_1 fxo_entry4(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    uint value = uint(input.texcoord4);
    float2 row3 = g_decalInstancingStream[value].row3.zw;
    output.sv_position0 = input.position0.w * g_viewProjMat[3] + mul(input.position0.xyz, (float3x4)g_viewProjMat);
    output.texcoord0 = float4(input.texcoord0, input.texcoord0 * row3);
    output.texcoord1 = float4(g_decalInstancingStream[value].row3.xy, row3);
    output.texcoord2 = input.color0.w;
    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    float2 sum = frac(input.texcoord0.xy) * input.texcoord1.zw + input.texcoord1.xy;
    float4 map1Sample = tex2Dgrad(g_atlasMap1SmlSampler, sum, ddx(input.texcoord0.zw), ddy(input.texcoord0.zw));
    float2 sum1 = min(input.texcoord1.zw + input.texcoord1.xy, max(sum, input.texcoord1.xy)) - sum;
    float product = (dot(sum1, sum1) != 0.0 ? 0.0 : input.texcoord2) * map1Sample.w;
    if (product < 0.001)
    {
        discard;
    }
    output.sv_target0 = float4(map1Sample.xyz, product);
    output.sv_target1 = 0.0;
    return output;
}

technique PBS
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = (g_isRenderingVirtualTexture) ? INV_SRC_ALPHA : ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL : (g_cameraIsInsideDecal) ? GEQUAL : LEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_isRenderingVirtualTexture);
    }
}

technique PBSDisplacement
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = (g_isRenderingVirtualTexture) ? INV_SRC_ALPHA : ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL : (g_cameraIsInsideDecal) ? GEQUAL : LEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_isRenderingVirtualTexture);
    }
}

technique PBSParallax
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = (g_isRenderingVirtualTexture) ? INV_SRC_ALPHA : ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL : (g_cameraIsInsideDecal) ? GEQUAL : LEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_isRenderingVirtualTexture);
    }
}

technique PBSRoad
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = (g_isRenderingVirtualTexture) ? INV_SRC_ALPHA : ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL : (g_cameraIsInsideDecal) ? GEQUAL : LEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry3(g_isRenderingVirtualTexture);
    }
}

technique RoadMesh
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = (g_isRenderingVirtualTexture) ? INV_SRC_ALPHA : ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isRenderingVirtualTexture) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_cameraIsInsideDecal) ? LEQUAL : GEQUAL : (g_cameraIsInsideDecal) ? GEQUAL : LEQUAL;
            CullMode = (g_cameraIsInsideDecal) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = (g_useStencil) ? LESS : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = ALL;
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

