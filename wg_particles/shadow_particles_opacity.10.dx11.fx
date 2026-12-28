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

struct MeshParticleInstance
{
    float4 mulColor;
    float4 lightingParams;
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
float4 g_cloudsShadowParams = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0;
float4x4 g_cloudsShadowProjMat1;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
bool g_enableVisTunnel < bool exposed = false; string name = "Enable Visibility Tunnel"; string groupName = "Visibility Tunnel"; >;
float4 g_colorRTDRRParams;
float g_aspect_ratio : USER_ASPECT_RATIO = 0.75;
MeshParticleInstance g_meshParticlesInstancingStream[16];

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
selection int g_offscreenMode = 0 : [0, 1, 2];
selection int g_particleTransformMode = 0 : [0, 1, 2];
selection int g_particleTransparencyMode = 0 : [0, 1];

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
Texture2D g_cloudsShadowMap0;
Texture2D g_cloudsShadowMap1;
Texture2D g_particlesScalerRT;
Texture2D g_particlesOverdrawRT;
Texture2D g_colorRT;
Texture2D diffuseMap;
Texture2D g_depthAtlas;

sampler ColorSampler = sampler_state
{
    Texture = diffuseMap;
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

sampler g_vsmDepthAtlasTextureSampler = sampler_state
{
    Texture = g_vsmDepthAtlasTexture;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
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
    float4 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
    float texcoord1 : TEXCOORD1;
    float texcoord2 : TEXCOORD2;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float3 position0 : POSITION0;
    float3 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
    float4 texcoord2 : TEXCOORD2;
    float3 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
    float3 normal0 : NORMAL0;
    float3 binormal0 : BINORMAL0;
    float2 tangent0 : TANGENT0;
    float2 color1 : COLOR1;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform int ParticleTransformMode)
{
    VS_OUTPUT output;
    float3 sum = normalize(input.position0 - g_cameraPos.xyz) * (input.texcoord1.y - input.texcoord1.x)
        + input.position0;
    float2 sum3 = input.binormal0.xy * input.color1.y + (input.normal0.xy * input.color1.x + input.texcoord6.xy);

    output.texcoord0 = input.tangent0.xyxy * input.color1.xyxy + input.texcoord7;
    output.color0 = input.color0;
    output.texcoord2 = input.texcoord1.x;

    float product, product3, value1, sum4, product6;
    float2 product5, product1, product2, product4;
    float3 direction;
    float4 transformed;

    if (ParticleTransformMode == 2)
    {
        float3 sum1 = sum - g_cameraPos.xyz;
        bool condition = input.texcoord0.x < 0.0;
        int value = 0.0 < input.texcoord0.x ? 1 : 0;

        product = float(value + (condition ? -1 : 0))
            * sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0));

        float dotProduct = dot(sum1, float3(product, input.texcoord0.yz));
        float2 sum2 = sum1.yz - dotProduct * input.texcoord0.yz;

        direction = normalize(float3(sum2.y, sum1.x - dotProduct * product, sum2.x));
        product1 = input.texcoord0.yz * direction.xy;
        product2 = direction.yz * input.texcoord0.yz;
        product4 = input.texcoord0.yz * sum3.y;
    }
    else
    {
        if (ParticleTransformMode == 0)
        {
            transformed = mul(float4(sum, 1.0), g_viewProjMat);
            product3 = g_cameraDir.x * 0.0;
        }

        product5 = sum3 * abs(input.texcoord0.x);
        product6 = (input.binormal0.z * input.color1.y + (input.normal0.z * input.color1.x + input.texcoord6.z))
            * abs(input.texcoord0.x);

        if (ParticleTransformMode == 0)
        {
            sum4 = transformed.z + product6;
        }
        else
        {
            value1 = product5.x;
        }
    }

    float value2;

    if (ParticleTransformMode == 2)
    {
        value1 = (product2.y - product1.x) * sum3.x + product * sum3.y;
    }
    else if (ParticleTransformMode == 1)
    {
        value2 = product5.y;
    }

    if (ParticleTransformMode == 2)
    {
        value2 = (direction.x * product - product1.y) * sum3.x + product4.x;
        product6 = (product2.x - product * direction.z) * sum3.x + product4.y;
    }

    float4 transformed1;

    if (ParticleTransformMode != 0)
    {
        transformed1 = mul(float4(float3(value1 + sum.x, value2 + sum.y, product6 + sum.z), 1.0), g_viewProjMat);
        output.sv_position0 = transformed1;
    }
    else
    {
        output.sv_position0 = float4(transformed.xy
            + length((g_cameraDir.z - product3) * g_viewProjMat[1].xyz + (g_cameraDir.x * 0.0 - g_cameraDir.y)
            * g_viewProjMat[2].xyz) * product5, sum4, transformed.w);
        output.texcoord1 = sum4;
    }

    if (ParticleTransformMode != 0)
    {
        output.texcoord1 = transformed1.z;
    }

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform int ParticleTransformMode)
{
    PS_OUTPUT output;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float4 vsmDepthAtlasTextureSample1 = tex2Dlod(g_vsmDepthAtlasTextureSampler,
        float4(input.sv_position0.xy * g_screen.zw, 0.0, 0.0));
    float2 sum1 = product + 0.0;
    float4 vsmDepthAtlasTextureSample2 = tex2Dlod(g_vsmDepthAtlasTextureSampler,
        float4(float2(product.x - g_screen.z, sum1.y), 0.0, 0.0));
    float2 sum = product + g_screen.zw;
    float4 vsmDepthAtlasTextureSample = tex2Dlod(g_vsmDepthAtlasTextureSampler,
        float4(float2(sum.x, sum1.y), 0.0, 0.0));
    float4 vsmDepthAtlasTextureSample3 = tex2Dlod(g_vsmDepthAtlasTextureSampler,
        float4(float2(sum1.x, sum.y), 0.0, 0.0));
    float4 vsmDepthAtlasTextureSample4 = tex2Dlod(g_vsmDepthAtlasTextureSampler,
        float4(float2(sum1.x, product.y - g_screen.w), 0.0, 0.0));
    float value = min(min(min(min(abs(vsmDepthAtlasTextureSample.x), abs(vsmDepthAtlasTextureSample1.x)),
        abs(vsmDepthAtlasTextureSample2.x)), abs(vsmDepthAtlasTextureSample3.x)), abs(vsmDepthAtlasTextureSample4.x));
    float value1 = max(max(max(max(abs(vsmDepthAtlasTextureSample.x), abs(vsmDepthAtlasTextureSample1.x)),
        abs(vsmDepthAtlasTextureSample2.x)), abs(vsmDepthAtlasTextureSample3.x)), abs(vsmDepthAtlasTextureSample4.x));
    float4 diffuseMapSample = tex2D(ColorSampler, input.texcoord0.xy);
    float ratio = 1.0 / g_projMat[2].z;
    float sum2 = input.texcoord1 * ratio + (1.0 - diffuseMapSample.w) * input.texcoord2;
    float ratio1 = 1.0 / (input.texcoord2 * 2.0);

    output.sv_target0 = float4(saturate(ratio1 * (value * ratio - sum2)), saturate(ratio1 * (value1 * ratio - sum2)),
        0.0, diffuseMapSample.w * input.color0.w);

    return output;
}

technique RenderInstanced
{
    pass Opacity
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 1) ? INV_DEST_ALPHA : ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ALWAYS;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN;
            ColorWriteMask1 = (g_offscreenMode == 1) ? ALPHA : NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_particleTransformMode);
        PixelShader = compile ps_4_0 fxo_entry1(g_particleTransformMode);
    }
}

