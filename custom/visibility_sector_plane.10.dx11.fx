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

ubuffer SectorParams
{
    float4 g_sectorParams < bool exposed = true; string xName = "Near size (meters)"; string yName = "Far size (meters)"; string zName = "Length (meters)"; string wName = "Height (meters)"; > = float4(10.0, 100.0, 200.0, 50.0);
    float4 g_tintColor < bool exposed = true; string name = "Tint color"; string control = "ColorPicker"; > = float4(0.0, 1.0, 0.0, 0.5);
    float g_colorMultiplier < bool exposed = true; string name = "Color multiplier"; > = 1.0;
    float4 g_alphaParams < bool exposed = true; string xName = "Max alpha"; string yName = "Distance fade power"; string zName = "Root fade hard (m)"; string wName = "Root fade soft (m)"; > = float4(0.5, 1.0, 0.0, 0.0);
    float2 g_tipFadeParams < bool exposed = true; string xName = "Tip fade hard (m from far end)"; string yName = "Tip fade soft (m)"; >;
    float4 g_lineParams < bool exposed = true; string xName = "Border line half-width (m)"; string yName = "Center line half-width (m)"; string zName = "Stripe length (m)"; string wName = "Stripe gap (m)"; > = float4(1.0, 2.0, 4.0, 4.0);
    float g_quarterLineHalfWidth < bool exposed = true; string name = "Quarter line half-width (m)"; > = 1.0;
    float g_quarterLineFarOffset < bool exposed = true; string name = "Quarter line offset at far plane (m)"; > = 25.0;
    float g_quarterLineAlphaScale < bool exposed = true; string name = "Quarter line alpha multiplier"; > = 1.0;
    float4 g_rulerParams < bool exposed = true; string xName = "Ruler tick spacing (m)"; string yName = "Ruler tick half-length (m)"; string zName = "Ruler tick half-width (m)"; string wName = "Ruler alpha multiplier"; > = float4(10.0, 1.0, 0.1, 1.0);
    float4 g_borderLineColor < bool exposed = true; string name = "Border line color"; string control = "ColorPicker"; > = float4(1.0, 0.0, 0.0, 1.0);
    float g_borderLineColorMultiplier < bool exposed = true; string name = "Border line color multiplier (HDR)"; > = 1.0;
    float4 g_centerLineColor < bool exposed = true; string name = "Center/stripe line color"; string control = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
    float4 g_overlayUV < bool exposed = true; string xyName = "Layer 1 UV scale (tiles per meter)"; string zwName = "Layer 1 scroll speed (UV/s)"; string groupName = "Sector.Overlay"; > = float4(0.5, 0.5, 0.0, 0.1);
    float4 g_overlayUV2 < bool exposed = true; string xyName = "Layer 2 UV scale (tiles per meter)"; string zwName = "Layer 2 scroll speed (UV/s)"; string groupName = "Sector.Overlay"; > = float4(0.3, 0.7, 0.0, 0.2);
    float2 g_opaqueHeightFade < bool exposed = true; string xName = "Opaque fade fully visible height (m, relative to origin)"; string yName = "Opaque fade fully transparent height (m, relative to origin)"; string groupName = "Sector.Overlay"; > = float2(-1.0, 2.0);
    float2 g_lateralFade < bool exposed = true; string xName = "Lateral fade fully visible at |lateral|/edgeHalfWidth"; string yName = "Lateral fade fully transparent at |lateral|/edgeHalfWidth"; > = float2(0.0, 1.0);
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;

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
selection bool g_enableOverlayTexture < bool exposed = true; string name = "Enable overlay texture"; string groupName = "Sector.Overlay"; > = false : [false, true];
selection bool g_enableOverlaySecondTap < bool exposed = true; string name = "Enable overlay second tap"; string groupName = "Sector.Overlay"; > = false : [false, true];
selection bool g_enableStripes < bool exposed = true; string name = "Enable stripes"; > = false : [false, true];
selection bool g_enableQuarterLines < bool exposed = true; string name = "Enable quarter lines"; > = true : [false, true];
selection bool g_enableRuler < bool exposed = true; string name = "Enable ruler"; > = false : [false, true];
selection bool g_excludeFlora < bool exposed = true; string name = "Exclude flora"; > = true : [false, true];
selection bool g_cameraIsInsideSector < bool exposed = true; string name = "Camera is inside sector"; > = false : [true, false];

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
Texture2D g_overlayTex < bool exposed = true; string name = "Overlay texture"; string groupName = "Sector.Overlay"; >;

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
sampler g_lastFrameAvgLumMapSampler = sampler_state
{
    Texture = g_lastFrameAvgLumMap;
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

sampler g_overlayTexSampler = sampler_state
{
    Texture = g_overlayTex;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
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
    float2 texcoord1 : TEXCOORD1;
    float texcoord2 : TEXCOORD2;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    nointerpolation float texcoord2 : TEXCOORD2;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
    uint sv_vertexid0 : SV_VertexID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float2 value = dot(g_world[2].xz, g_world[2].xz) < 1e-06 ? g_world[1].xz : g_world[2].xz;
    float2 product = rsqrt(max(dot(value, value), 1e-12)) * value;
    float2 sum = g_sectorParams.xy + 0.01;
    float product1 = lerp(sum.x, sum.y, input.position0.z) * input.position0.x;
    float product2 = input.position0.z * g_sectorParams.z;
    float sum1 = dot(float2(product2, product1), product) + g_world[3].x;
    float sum2 = (input.position0.y - 0.5) * g_sectorParams.w + g_world[3].y;
    float sum3 = dot(float2(product2, product1), float2(product.y, -product.x)) + g_world[3].z;

    output.sv_position0 = mul(float4(float3(sum1, sum2, sum3), 1.0), g_viewProjMat);
    output.texcoord0 = float3(sum1, sum2, sum3);
    output.texcoord1 = input.texcoord0;
    output.texcoord2 = min(max(tex2Dlod(g_lastFrameAvgLumMapSampler, float4(float2(0.0, 0.0), 0.0, 0.0)).x, 0.02),
        50.0);

    return output;
}

PS_OUTPUT fxo_entry1()
{
    PS_OUTPUT output;

    output.sv_target0 = 0.0;

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    float2 value = dot(g_world[2].xz, g_world[2].xz) < 1e-06 ? g_world[1].xz : g_world[2].xz;
    float2 product = rsqrt(max(dot(value, value), 1e-12)) * value;
    float2 sum = g_sectorParams.xy + 0.01;
    float product1 = lerp(sum.x, sum.y, input.position0.z) * input.position0.x;
    float product2 = input.position0.z * g_sectorParams.z;
    float sum1 = dot(float2(product2, product1), product) + g_world[3].x;
    float sum2 = (input.position0.y - 0.5) * g_sectorParams.w + g_world[3].y;
    float sum3 = dot(float2(product2, product1), float2(product.y, -product.x)) + g_world[3].z;

    output.sv_position0 = mul(float4(float3(sum1, sum2, sum3), 1.0), g_viewProjMat);
    output.texcoord0 = float3(sum1, sum2, sum3);
    output.texcoord1 = input.texcoord0;
    output.texcoord2 = min(max(tex2Dlod(g_lastFrameAvgLumMapSampler, float4(float2(0.0, 0.0), 0.0, 0.0)).x, 0.02),
        50.0);

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT_1 input, uniform bool EnableOverlaySecondTap, uniform bool EnableOverlayTexture,
    uniform bool EnableQuarterLines, uniform bool EnableRuler, uniform bool EnableStripes)
{
    PS_OUTPUT output;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float value = ceil(g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).w * 255.0);
    float value1 = value >= 128.0 ? value - 128.0 : value;
    float value2 = value1 >= 64.0 ? value1 - 64.0 : value1;
    float value3 = value2 >= 32.0 ? value2 - 32.0 : value2;

    if (int(value3 - float(int(value3) / 8) * 8.0) == 5)
    {
        discard;
    }

    float2 value4 = dot(g_world[2].xz, g_world[2].xz) < 1e-06 ? g_world[1].xz : g_world[2].xz;
    float2 product1 = value4 * rsqrt(max(dot(value4, value4), 1e-12));
    float ratio = 1.0 / max(g_sectorParams.z, 0.0001);
    float product2 = g_sectorParams.x * 0.5;
    float product3 = g_sectorParams.y * 0.5;
    float product4 = ratio * (product3 - product2);
    float ratio1 = 1.0 / abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x);
    float3 transformed = mul(float4(float3(product / g_DRRParams.xy - g_TAAParams.xy, ratio1), 1.0),
        g_worldReconstructionMat).xzw;
    float2 ratio2 = transformed.xy / transformed.z;
    float2 product6 = input.sv_position0.xy * g_screen.zw;
    float2 sum2 = (product6 + 0.0) / g_DRRParams.xy - g_TAAParams.xy;
    float2 sum1 = (product6 + g_screen.zw) / g_DRRParams.xy - g_TAAParams.xy;
    float3 transformed1 = mul(float4(float3(sum1.x, sum2.y, ratio1), 1.0), g_worldReconstructionMat).xzw;
    float2 ratio3 = transformed1.xy / transformed1.z;
    float3 transformed2 = mul(float4(float3(sum2.x, sum1.y, ratio1), 1.0), g_worldReconstructionMat).xzw;
    float value6 = max(max(length(transformed2.xy / transformed2.z - ratio2), length(ratio3 - ratio2)), 0.0001);
    float2 sum3 = ratio2 - g_world[3].xz;
    float dotProduct = dot(product1, sum3);
    float dotProduct1 = dot(float2(product1.y, -product1.x), sum3);
    float blended = lerp(product2, product3, saturate(ratio * dotProduct));
    float ratio4 = 1.0 / max(blended, 0.0001);
    float factor = saturate((dotProduct - g_alphaParams.z) * (1.0 / g_alphaParams.w));
    float product7 = factor * factor * (3.0 - factor * 2.0);
    float factor1 = saturate(1.0 / g_tipFadeParams.y * (g_sectorParams.z - dotProduct - g_tipFadeParams.x));
    float product8 = factor1 * factor1 * (3.0 - factor1 * 2.0);
    float sum4 = (value6 + g_lineParams.x) * ratio4 + g_lateralFade.y;
    float factor2 = saturate((abs(dotProduct1) * ratio4 - sum4) * (1.0 / (g_lateralFade.x - sum4)));
    float product9 = factor2 * factor2 * (3.0 - factor2 * 2.0);
    float product10 = product8 * product9;

    if (min(min(product7, product10), 1.0) - 0.001 < 0.0)
    {
        discard;
    }

    float2 value7 = max(g_lineParams.xy, 0.0001);
    float2 value9;

    if (!EnableQuarterLines || !EnableStripes)
    {
        value9 = min(value7, value6);
    }
    else
    {
        value9 = min(value6, value7);
    }

    float2 ratio5 = 1.0 / value9;
    float factor3 = saturate((abs(abs(dotProduct1) - blended) * rsqrt(product4 * product4 + 1.0) - g_lineParams.x)
        * ratio5.x);
    float sum5 = 1.0 - (3.0 - factor3 * 2.0) * (factor3 * factor3);
    float factor4 = saturate(ratio5.y * (abs(dotProduct1) - g_lineParams.y));
    float sum6 = 1.0 - (3.0 - factor4 * 2.0) * (factor4 * factor4);
    float product12 = saturate(g_quarterLineAlphaScale) * sum6;

    if (EnableQuarterLines)
    {
        float value5 = max(g_quarterLineHalfWidth, 0.0001);
        float product5 = ratio * max(g_quarterLineFarOffset, 0.0);
        float sum = product5 * product5 + 1.0;
        float factor5 = saturate((abs(abs(dotProduct1) - product5 * dotProduct) * rsqrt(sum) - g_quarterLineHalfWidth)
            * (1.0 / min(value5, value6)));
        float sum7 = 1.0 - (3.0 - factor5 * 2.0) * (factor5 * factor5);

        if (EnableStripes)
        {
            float2 value8 = max(g_lineParams.zw, float2(0.0001, 0.0));
            float ratio6 = 1.0 / (value8.y + value8.x);

            sum7 *= ratio6 * value8.x >= frac(ratio6 * dotProduct) ? 1.0 : 0.0;
        }

        sum6 = max(sum7, sum6);
        product12 = max(sum7, product12);
    }

    float product11;

    if (EnableRuler)
    {
        float4 value10 = max(g_rulerParams.xyzy, float4(0.0001, 0.0, 0.0001, 0.0001));
        float2 value11;

        if (!EnableQuarterLines)
        {
            value11 = min(value6, value10.zw);
        }
        else
        {
            value11 = min(value10.zw, value6);
        }

        float2 ratio7 = 1.0 / value11;
        float factor6 = saturate((abs(dotProduct1) - value10.y) * ratio7.y);
        float sum8 = 3.0 - factor6 * 2.0;
        float factor7 = saturate(ratio7.x
            * (abs(dotProduct - value10.x * floor(dotProduct * (1.0 / value10.x) + 0.5)) - value10.z));
        float value12 = dotProduct >= value10.x ? 1.0 : 0.0;

        product11 = (1.0 - sum8 * (factor6 * factor6)) * (1.0 - (3.0 - factor7 * 2.0) * (factor7 * factor7)) * value12;
    }

    if (!EnableQuarterLines || !EnableRuler)
    {
        sum6 = max(sum6, 0.0);
        product12 = max(product12, 0.0);
    }

    if (EnableRuler)
    {
        sum6 = max(product11, sum6);
        product12 = max(saturate(g_rulerParams.w) * product11, product12);
    }

    float3 sum9 = g_borderLineColor.xyz * g_borderLineColorMultiplier * sum5 + (1.0 - sum5)
        * (sum6 * g_centerLineColor.xyz);
    float factor8 = saturate(max(product12 * g_centerLineColor.w, sum5 * g_borderLineColor.w));
    float value14, value15;
    float3 value16;
    float4 value13;

    if (EnableOverlayTexture)
    {
        float2 product13 = g_time.x * g_overlayUV.zw;
        float4 overlayTexSample = tex2D(g_overlayTexSampler,
            float2(dotProduct1 * g_overlayUV.x + product13.x, dotProduct * g_overlayUV.y + product13.y));
        float4 product15, product16;

        if (EnableOverlaySecondTap)
        {
            float2 product14 = g_time.x * g_overlayUV2.zw;

            product15 = (tex2D(g_overlayTexSampler,
                float2(dotProduct1 * g_overlayUV2.x + product14.x, dotProduct * g_overlayUV2.y + product14.y))
                + overlayTexSample) * g_tintColor;
            product16 = -product15 * 0.5;
        }
        else
        {
            value13 = overlayTexSample * g_tintColor;
        }

        if (EnableOverlaySecondTap)
        {
            value13 = product15 * 0.5;
        }
        else
        {
            value14 = -g_tintColor.w * overlayTexSample.w;
        }

        if (EnableOverlaySecondTap)
        {
            value14 = product16.w;
        }
        else
        {
            value16 = -g_tintColor.xyz * overlayTexSample.xyz;
        }

        if (EnableOverlaySecondTap)
        {
            value16 = product16.xyz;
        }
    }
    else
    {
        value15 = lerp(g_tintColor.w, 1.0, factor8);
    }

    float3 value17;

    if (EnableOverlayTexture)
    {
        value15 = factor8 * (value14 + 1.0) + value13.w;
    }
    else
    {
        value17 = lerp(g_tintColor.xyz, sum9, factor8);
    }

    if (EnableOverlayTexture)
    {
        value17 = factor8 * (value16 + sum9) + value13.xyz;
    }

    output.sv_target0 = float4(value17 * g_colorMultiplier * input.texcoord2,
        (sum5 * (1.0 - product9 * product8) + product10) * (product7 * value15));

    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT_1 input, uniform bool EnableOverlaySecondTap, uniform bool EnableOverlayTexture,
    uniform bool EnableQuarterLines, uniform bool EnableRuler, uniform bool EnableStripes)
{
    PS_OUTPUT output;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float value = ceil(g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).w * 255.0);
    float value1 = value >= 128.0 ? value - 128.0 : value;
    float value2 = value1 >= 64.0 ? value1 - 64.0 : value1;
    float value3 = value2 >= 32.0 ? value2 - 32.0 : value2;

    if (int(value3 - float(int(value3) / 8) * 8.0) == 5)
    {
        discard;
    }

    float2 value4 = dot(g_world[2].xz, g_world[2].xz) < 1e-06 ? g_world[1].xz : g_world[2].xz;
    float2 product1 = value4 * rsqrt(max(dot(value4, value4), 1e-12));
    float ratio = 1.0 / max(g_sectorParams.z, 0.0001);
    float product2 = g_sectorParams.x * 0.5;
    float product3 = g_sectorParams.y * 0.5;
    float product4 = ratio * (product3 - product2);
    float ratio1 = 1.0 / abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x);
    float4 transformed = mul(float4(float3(product / g_DRRParams.xy - g_TAAParams.xy, ratio1), 1.0),
        g_worldReconstructionMat);
    float3 ratio2 = transformed.xyz / transformed.w;
    float2 product6 = input.sv_position0.xy * g_screen.zw;
    float2 sum2 = (product6 + 0.0) / g_DRRParams.xy - g_TAAParams.xy;
    float2 sum1 = (product6 + g_screen.zw) / g_DRRParams.xy - g_TAAParams.xy;
    float3 transformed1 = mul(float4(float3(sum1.x, sum2.y, ratio1), 1.0), g_worldReconstructionMat).xzw;
    float2 ratio3 = transformed1.xy / transformed1.z;
    float3 transformed2 = mul(float4(float3(sum2.x, sum1.y, ratio1), 1.0), g_worldReconstructionMat).xzw;
    float3 sum3 = ratio2 - g_world[3].xyz;
    float dotProduct = dot(product1, sum3.xz);
    float dotProduct1 = dot(float2(product1.y, -product1.x), sum3.xz);
    float blended = lerp(product2, product3, saturate(ratio * dotProduct));
    float value6 = max(max(length(transformed2.xy / transformed2.z - ratio2.xz), length(ratio3 - ratio2.xz)), 0.0001);
    float ratio4 = 1.0 / max(blended, 0.0001);
    float factor = saturate(1.0 / g_alphaParams.w * (dotProduct - g_alphaParams.z));
    float product7 = factor * factor * (3.0 - factor * 2.0);
    float factor1 = saturate((g_sectorParams.z - dotProduct - g_tipFadeParams.x) * (1.0 / g_tipFadeParams.y));
    float product8 = factor1 * factor1 * (3.0 - factor1 * 2.0);
    float sum4 = (value6 + g_lineParams.x) * ratio4 + g_lateralFade.y;
    float factor2 = saturate((abs(dotProduct1) * ratio4 - sum4) * (1.0 / (g_lateralFade.x - sum4)));
    float product9 = factor2 * factor2 * (3.0 - factor2 * 2.0);
    float product10 = product8 * product9;
    float factor3 = saturate(1.0 / (g_opaqueHeightFade.x - g_opaqueHeightFade.y) * (sum3.y - g_opaqueHeightFade.y));
    float product11 = factor3 * factor3 * (3.0 - factor3 * 2.0);
    float2 ratio5 = 1.0 / min(value6, max(g_lineParams.xy, 0.0001));
    float factor4 = saturate((abs(abs(dotProduct1) - blended) * rsqrt(product4 * product4 + 1.0) - g_lineParams.x)
        * ratio5.x);
    float sum5 = 1.0 - (3.0 - factor4 * 2.0) * (factor4 * factor4);
    float factor5 = saturate(ratio5.y * (abs(dotProduct1) - g_lineParams.y));
    float sum6 = 1.0 - (3.0 - factor5 * 2.0) * (factor5 * factor5);
    float product13 = saturate(g_quarterLineAlphaScale) * sum6;
    float sum7;

    if (EnableQuarterLines)
    {
        float value5 = max(g_quarterLineHalfWidth, 0.0001);
        float product5 = ratio * max(g_quarterLineFarOffset, 0.0);
        float sum = product5 * product5 + 1.0;
        float factor6 = saturate(1.0 / min(value5, value6)
            * (abs(abs(dotProduct1) - product5 * dotProduct) * rsqrt(sum) - g_quarterLineHalfWidth));

        sum7 = 1.0 - (3.0 - factor6 * 2.0) * (factor6 * factor6);

        if (EnableStripes)
        {
            float2 value7 = max(g_lineParams.zw, float2(0.0001, 0.0));
            float ratio6 = 1.0 / (value7.y + value7.x);

            sum7 *= ratio6 * value7.x >= frac(dotProduct * ratio6) ? 1.0 : 0.0;
        }

        product13 = max(sum7, product13);

        if (!EnableOverlayTexture || !EnableRuler)
        {
            sum6 = max(sum7, sum6);
        }
    }

    float4 overlayTexSample, product16, product17;

    if (!EnableOverlayTexture)
    {
        if (min(product11, min(product10, product7)) - 0.001 < 0.0)
        {
            discard;
        }
    }
    else
    {
        if (min(product11, min(product7, product10)) - 0.001 < 0.0)
        {
            discard;
        }

        float2 product14 = g_time.x * g_overlayUV.zw;

        overlayTexSample = tex2D(g_overlayTexSampler,
            float2(dotProduct1 * g_overlayUV.x + product14.x, dotProduct * g_overlayUV.y + product14.y));

        if (EnableOverlaySecondTap)
        {
            float2 product15 = g_time.x * g_overlayUV2.zw;

            product16 = (overlayTexSample
                + tex2D(g_overlayTexSampler,
                float2(dotProduct1 * g_overlayUV2.x + product15.x, dotProduct * g_overlayUV2.y + product15.y)))
                * g_tintColor;
            product17 = -product16 * 0.5;
        }
    }

    if (!EnableQuarterLines || !EnableRuler)
    {
        sum7 = 0.0;
    }

    if (EnableOverlayTexture || !EnableQuarterLines || !EnableRuler)
    {
        sum6 = max(sum6, sum7);

        if (!EnableQuarterLines || !EnableRuler)
        {
            product13 = max(product13, 0.0);
        }
    }

    if (EnableRuler)
    {
        float4 value8 = max(g_rulerParams.xyzy, float4(0.0001, 0.0, 0.0001, 0.0001));
        float2 ratio7 = 1.0 / min(value6, value8.zw);
        float factor7 = saturate((abs(dotProduct1) - value8.y) * ratio7.y);
        float sum8 = 1.0 - (3.0 - factor7 * 2.0) * (factor7 * factor7);
        float factor8 = saturate(ratio7.x
            * (abs(dotProduct - value8.x * floor(dotProduct * (1.0 / value8.x) + 0.5)) - value8.z));
        float product12 = (dotProduct >= value8.x ? 1.0 : 0.0)
            * (sum8 * (1.0 - (3.0 - factor8 * 2.0) * (factor8 * factor8)));

        sum6 = max(product12, sum6);
        product13 = max(saturate(g_rulerParams.w) * product12, product13);
    }

    float3 sum9 = g_borderLineColor.xyz * g_borderLineColorMultiplier * sum5 + (1.0 - sum5)
        * (sum6 * g_centerLineColor.xyz);
    float factor9 = saturate(max(product13 * g_centerLineColor.w, sum5 * g_borderLineColor.w));
    float value10, value11;
    float3 value12;
    float4 value9;

    if (EnableOverlayTexture)
    {
        if (!EnableOverlaySecondTap)
        {
            value9 = overlayTexSample * g_tintColor;
        }
        else
        {
            value9 = product16 * 0.5;
        }

        if (!EnableOverlaySecondTap)
        {
            value10 = -g_tintColor.w * overlayTexSample.w;
        }
        else
        {
            value10 = product17.w;
        }

        if (!EnableOverlaySecondTap)
        {
            value12 = -g_tintColor.xyz * overlayTexSample.xyz;
        }
        else
        {
            value12 = product17.xyz;
        }
    }
    else
    {
        value11 = lerp(g_tintColor.w, 1.0, factor9);
    }

    float3 value13;

    if (EnableOverlayTexture)
    {
        value11 = factor9 * (value10 + 1.0) + value9.w;
    }
    else
    {
        value13 = lerp(g_tintColor.xyz, sum9, factor9);
    }

    if (EnableOverlayTexture)
    {
        value13 = factor9 * (value12 + sum9) + value9.xyz;
    }

    output.sv_target0 = float4(value13 * g_colorMultiplier * input.texcoord2,
        (sum5 * (1.0 - product9 * product8) + product10) * (product11 * (product7 * value11)));

    return output;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; bool skinned = false; bool instanced = false; bool dualUV = false; >
{
    pass MarkStencil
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_cameraIsInsideSector) ? GEQUAL : LEQUAL;
            CullMode = (g_cameraIsInsideSector) ? CW : CCW;
            FillMode = SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 15;
            StencilMask = (g_excludeFlora) ? 96 : 0;
            StencilWriteMask = 15;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1();
    }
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = CW;
            FillMode = SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = ZERO;
            StencilPass = ZERO;
            StencilRef = 15;
            StencilMask = 143;
            StencilWriteMask = 15;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry2();
        PixelShader = compile ps_5 fxo_entry3(g_enableOverlaySecondTap, g_enableOverlayTexture, g_enableQuarterLines, g_enableRuler, g_enableStripes);
    }
    pass FillOtherOpaque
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
            DepthFunc = GEQUAL;
            CullMode = CW;
            FillMode = SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = ZERO;
            StencilPass = ZERO;
            StencilRef = 143;
            StencilMask = 143;
            StencilWriteMask = 15;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry2();
        PixelShader = compile ps_5 fxo_entry4(g_enableOverlaySecondTap, g_enableOverlayTexture, g_enableQuarterLines, g_enableRuler, g_enableStripes);
    }
}

