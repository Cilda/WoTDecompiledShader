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
float4 uTransform < bool exposed = true; string name = "U Transform"; string desc = "The U-transform vector for the diffuse material"; string groupName = "Material Settings.Shading"; float4 range = {-100, 100, 0.01, 2}; > = float4(1.0, 0.0, 0.0, 0.0);
float4 vTransform < bool exposed = true; string name = "V Transform"; string desc = "The V-transform vector for the diffuse material"; string groupName = "Material Settings.Shading"; float4 range = {-100, 100, 0.01, 2}; > = float4(0.0, 1.0, 0.0, 0.0);
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
int textureOperation < bool exposed = true; string name = "Texture Operation"; string desc = "D3D Texture Stage operation to use for blending the layer"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('DISABLE',                   1);('SELECTARG1',                2);('SELECTARG2',                3);('MODULATE',                  4);('MODULATE2X',                5);('MODULATE4X',                6);('ADD',                       7);('ADDSIGNED',                 8);('ADDSIGNED2X',               9);('SUBTRACT',                  10);('ADDSMOOTH',                 11);('BLENDDIFFUSEALPHA',         12);('BLENDTEXTUREALPHA',         13);('BLENDFACTORALPHA',          14);('BLENDTEXTUREALPHAPM',       15);('BLENDCURRENTALPHA',         16);('PREMODULATE',               17);('MODULATEALPHA_ADDCOLOR',    18);('MODULATECOLOR_ADDALPHA',    19);('MODULATEINVALPHA_ADDCOLOR', 20);('MODULATEINVCOLOR_ADDALPHA', 21);('BUMPENVMAP',                22);('BUMPENVMAPLUMINANCE',       23);('DOTPRODUCT3',               24);('MULTIPLYADD',               25);('LERP',                      26);"; > = 18;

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
selection bool alphaTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Material Settings.Alpha Test"; > = false : [true, false];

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
Texture2D otherMap < bool exposed = true; string name = "Other Map"; string desc = "The other map for the material, to which the uv transform will be applied."; string groupName = "Texture Maps"; >;
Texture2D diffuseMap < bool exposed = true; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;

SamplerState SS_FILTER_LINEAR_ADDRESS_CLAMP_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler diffuseSampler = sampler_state
{
    Texture = diffuseMap;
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

sampler otherSampler = sampler_state
{
    Texture = otherMap;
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
    float4 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    float value = float(input.normal0 >> 8u & 255u);
    float value1 = float(input.normal0 >> 16u & 255u);
    float4 transformed1 = mul(float4(transformed, 1.0), g_jitteredViewProjMat);
    float4 factor = saturate((transformed.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value2 = max(factor.yw, factor.xz);
    float value3 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - transformed.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value2.y, value2.x) : 0.0;
    float3 sum = transformed - g_cameraPos.xyz;
    float dotProduct = dot(sum, sum);
    float product = (0.001 < abs(sum.y) ? sum.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
    float product1 = dotProduct * rsqrt(dotProduct);
    float3 product2 = pow(saturate(dot(normalize(sum), -g_sunLight.m_dir)),
        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
    float product3 = max(product1 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio;
    float blended = lerp(1.0
        - min(exp2(-(max(product1 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0, value3);
    float3 product4 = (g_fogParams.m_colorEdgeFog.xyz * blended + lerp(1.0 - min(exp2(-product3), 1.0), 1.0, value3)
        * product2) * g_fogParams.m_scatterStartEnabled.y;
    float sum1 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    if (g_volumetricFogParams.fogEnabled != 0u)
    {
        float2 factor1 = saturate(transformed1.xy / transformed1.w * float2(0.5, -0.5) + 0.5);
        float value4 = float(g_volumetricFogParams.fogTextureDepth);
        float sum2 = length(sum) / g_volumetricFogParams.fogDistance * value4 / g_volumetricFogParams.curveCConst + 1.0;
        float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(factor1, saturate(log2(sum2) * g_volumetricFogParams.curvePConst * 1.0000002 / value4)), 0.0);
        product4 = product4 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
        sum1 *= volumetricFogTextureSample.w;
    }
    bool condition = 0.0 != g_localFogForwardEnable.x;
    output.sv_position0 = transformed1;
    output.texcoord0 = float4(input.texcoord0,
        dot(float4(input.texcoord0, 1.0, 1.0), float4(uTransform.xy, g_time.x * uTransform.z, uTransform.w)),
        dot(float4(input.texcoord0, 1.0, 1.0), float4(vTransform.xy, g_time.x * vTransform.z, vTransform.w)));
    output.texcoord1 = normalize(mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value * 0.007874016 - 1.0,
        value1 * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord2 = transformed;
    output.texcoord3 = float4(condition ? product4 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product4, condition ? sum1 * g_localFogForwardParams.w : sum1);
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool AlphaTestEnable)
{
    PS_OUTPUT output;
    float4 diffuseMapSample = tex2D(diffuseSampler, input.texcoord0.xy);
    float4 otherMapSample = tex2D(otherSampler, input.texcoord0.zw);
    float3 value;
    if (textureOperation == 18)
    {
        value = diffuseMapSample.w * otherMapSample.xyz + diffuseMapSample.xyz;
    }
    else
    {
        float3 sum = diffuseMapSample.xyz + otherMapSample.xyz;
        float3 product = diffuseMapSample.xyz * otherMapSample.xyz;
        float3 sum1 = (1.0 - diffuseMapSample.w) * otherMapSample.xyz + diffuseMapSample.xyz;
        bool4 condition = textureOperation == int4(7, 4, 20, 2);
        float3 sum2 = product * 2.0;
        bool3 condition1 = textureOperation == int3(3, 5, 6);
        float3 product1 = product * 4.0;
        value = condition.x ? sum : condition.y ? product : condition.z ? sum1 : condition.w ? diffuseMapSample.xyz
            : condition1.x ? otherMapSample.xyz : condition1.y ? sum2 : condition1.z ? product1 : sum;
    }
    float3 direction = normalize(input.texcoord1);
    float dotProduct = dot(g_sh9[2], float4(1.0, direction.yzx));
    float value1 = max(dot(g_sh9[0], float4(1.0, direction.yzx)), 0.0001);
    float value2 = max(dot(g_sh9[1], float4(1.0, direction.yzx)), 0.0001);
    float3 product2 = saturate(dot(-g_sunLight.m_dir.yzx, direction.yzx)) * g_sunLight.m_color.xyz;
    output.sv_target0 = float4((product2.x + value1) * value.x, (product2.y + value2) * value.y,
        (product2.z + max(dotProduct, 0.0001)) * value.z, diffuseMapSample.w);
    if (AlphaTestEnable)
    {
        if (diffuseMapSample.w - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }
    return output;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; bool skinned = false; bool instanced = false; bool dualUV = false; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = (srcBlend < 6) ? (srcBlend < 3) ? (srcBlend < 2) ? ZERO : ONE : (srcBlend < 4) ? SRC_COLOR : (srcBlend < 5) ? INV_SRC_COLOR : SRC_ALPHA : (srcBlend < 9) ? (srcBlend < 7) ? INV_SRC_ALPHA : (srcBlend < 8) ? DEST_ALPHA : INV_DEST_ALPHA : (srcBlend < 10) ? DEST_COLOR : (srcBlend < 11) ? INV_DEST_COLOR : SRC_ALPHA_SAT;
            DestBlend = (destBlend < 6) ? (destBlend < 3) ? (destBlend < 2) ? ZERO : ONE : (destBlend < 4) ? SRC_COLOR : (destBlend < 5) ? INV_SRC_COLOR : SRC_ALPHA : (destBlend < 9) ? (destBlend < 7) ? INV_SRC_ALPHA : (destBlend < 8) ? DEST_ALPHA : INV_DEST_ALPHA : (destBlend < 10) ? DEST_COLOR : (destBlend < 11) ? INV_DEST_COLOR : SRC_ALPHA_SAT;
            BlendOp = ADD;
            SrcBlendAlpha = (srcBlend < 6) ? (srcBlend < 3) ? (srcBlend < 2) ? ZERO : ONE : (srcBlend < 4) ? SRC_ALPHA : (srcBlend < 5) ? INV_SRC_ALPHA : SRC_ALPHA : (srcBlend < 9) ? (srcBlend < 7) ? INV_SRC_ALPHA : (srcBlend < 8) ? DEST_ALPHA : INV_DEST_ALPHA : (srcBlend < 10) ? DEST_ALPHA : (srcBlend < 11) ? INV_DEST_ALPHA : SRC_ALPHA_SAT;
            DestBlendAlpha = (destBlend < 6) ? (destBlend < 3) ? (destBlend < 2) ? ZERO : ONE : (destBlend < 4) ? SRC_ALPHA : (destBlend < 5) ? INV_SRC_ALPHA : SRC_ALPHA : (destBlend < 9) ? (destBlend < 7) ? INV_SRC_ALPHA : (destBlend < 8) ? DEST_ALPHA : INV_DEST_ALPHA : (destBlend < 10) ? DEST_ALPHA : (destBlend < 11) ? INV_DEST_ALPHA : SRC_ALPHA_SAT;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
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
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable);
    }
}

