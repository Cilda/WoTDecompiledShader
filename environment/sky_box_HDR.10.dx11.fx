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
float parallax < bool exposed = true; string name = "Vertical Parallax"; string desc = "How much the cloud layer moves up and down with the camera"; float4 range = {0, 0.1, 0.01, 3}; > = 0.01;
int occlusionAlphaRef : EnvironmentOcclusionAlphaRef;
float2 windScale = float2(-0.0019, 0.0019);
bool isBWSkyBox = true;
float4x4 g_world : World;
float g_yBias < bool exposed = true; string name = "Height texture scaling"; string desc = "Height texture scaling because of cutting skybox textures at the bottom"; float4 range = {0.1, 2, 0.001, 3}; > = 1.5;
float g_xBias < bool exposed = true; string name = "Skybox rotation"; string desc = "Skybox rotation. The same as the geometry at -0.25(-90 degrees)."; float4 range = {-1, 1, 0.001, 3}; > = -0.25;
float g_frequency < bool exposed = true; string name = "Frequency"; float4 range = {0, 1, 0.0001, 4}; > = 0.09;
float g_speed < bool exposed = true; string name = "Speed"; float4 range = {0, 3, 0.001, 3}; > = 1.5;
float g_horizon < bool exposed = true; string name = "Animation Height"; float4 range = {0, 0.5, 0.001, 3}; > = 0.02;
float g_direction < bool exposed = true; string name = "Direction"; float4 range = {0, 360, 0.001, 3}; >;
float g_flip < bool exposed = true; string name = "Flip second layer"; > = 1.0;
float g_horizontalFlip < bool exposed = true; string name = "Flip u-coordinate"; >;
float g_secondLDir < bool exposed = true; string name = "Second Layer Rotation"; float4 range = {0, 360, 0.001, 3}; >;
float g_toneMapExposureForward < bool exposed = true; string name = "Tone map exposure forward"; float4 range = {0, 100, 0.001, 3}; > = 2.0;
float g_toneMapBurnValueForward < bool exposed = true; string name = "Tone map burn value forward"; float4 range = {0, 100, 0.001, 3}; > = 1.0;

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
shared selection bool g_skyAnimationEnable : SkyAnimationEnable = false : [true, false];
shared selection bool g_orthoCameraEnable : OrthoCameraEnable = false : [true, false];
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
selection bool g_occlusionTest : EnvironmentOcclusionTest = false : [true, false];
selection bool g_useUncompressedSkybox < bool exposed = true; string name = "Use Uncompressed Skybox"; > = false : [true, false];
selection bool g_enableAnimatedSkybox < bool exposed = true; string name = "Enable Skybox Animation"; > = false : [true, false];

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
Texture2D diffuseMap < bool exposed = true; string name = "Cloud Map"; string desc = "The texture map for the cloud layer.  Alpha represents cloud density."; string groupName = "Textures Maps"; >;
Texture2D g_maskMap;

sampler diffuseSampler = sampler_state
{
    Texture = diffuseMap;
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

sampler g_maskMapSmlSampler = sampler_state
{
    Texture = g_maskMap;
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
    float4 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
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

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool EnableAnimatedSkybox, uniform bool SkyAnimationEnable)
{
    VS_OUTPUT output;
    float product = parallax * g_cameraPos.y;
    float product2 = (input.position0.y - g_cameraPos.y * parallax) * g_farPlane.x * 0.04;
    float2 product1 = input.position0.xz * g_farPlane.x * 0.04;
    float4 transformed = mul(float4(float3(product1.x, product2, product1.y), 1.0), g_world);
    float3 direction = normalize(transformed.xyz);
    float3 sum = transformed.w * g_environmentMat[3].xyw + mul(transformed.xyz, (float3x4)g_environmentMat).xyw;
    float value5, sum6, value19, value21, value24, value25, value2, value18, value20, value22, ratio, value3, value4;
    float2 value23;

    if (dot(direction, g_cameraDir) < 0.0)
    {
        if (EnableAnimatedSkybox && SkyAnimationEnable)
        {
            value5 = 0.0;
        }

        sum6 = 0.0;
        value19 = 0.0;

        if (EnableAnimatedSkybox && SkyAnimationEnable)
        {
            value21 = 0.0;
            value23 = 0.0;
        }

        value24 = 0.0;
        value25 = 0.0;

        if (EnableAnimatedSkybox && SkyAnimationEnable)
        {
            value2 = 0.0;
            value18 = 0.0;
        }

        value20 = 0.0;

        if (EnableAnimatedSkybox && SkyAnimationEnable)
        {
            value22 = 0.0;
        }

        ratio = 0.0;

        if (EnableAnimatedSkybox && SkyAnimationEnable)
        {
            value3 = 0.0;
            value4 = 0.0;
        }
    }
    else
    {
        float value = rsqrt(dot(g_cameraDir.xz, g_cameraDir.xz));
        float product3 = value * 0.0;
        float2 direction1 = normalize(g_cameraDir.xz);
        float sum1 = value * 0.0 - direction1.y;
        float sum2 = direction1.y * 0.0 - direction1.x * 0.0;
        float sum3 = direction1.x - product3;
        float value1 = sqrt(1.0 - abs(g_world[2].z));
        float sum4 = ((0.074261 - abs(g_world[2].z) * 0.0187293) * abs(g_world[2].z) - 0.2121144) * abs(g_world[2].z)
            + 1.5707288;
        float sum5 = sum4 * value1 + (g_world[2].z < -g_world[2].z ? 3.1415927 - value1 * sum4 * 2.0 : 0.0);

        ratio = g_world[3].y / length(float3(product1.x, product2, product1.y));
        sum6 = product * 0.2 + 1.0;

        float sum9 = direction.y * sum6 - ratio;
        float product19 = 1.0 / max(abs(direction1.x), abs(direction1.y)) * min(abs(direction1.x), abs(direction1.y));
        float product20 = product19 * product19;
        float sum33 = product20 * (product20 * (product20 * (product20 * 0.0208351 - 0.085133) + 0.180141) - 0.3302995)
            + 0.999866;
        float product21 = sum33 * product19;
        float sum34 = (direction1.x < -direction1.x ? -3.1415927 : 0.0)
            + (product19 * sum33 + (abs(direction1.x) < abs(direction1.y) ? 1.5707964 - product21 * 2.0 : 0.0));
        float value16 = min(direction1.x, direction1.y);
        float value17 = max(direction1.x, direction1.y);
        float sum12, sum15, sum16, sum26, value8, sum28, value9, value10, sum31, value11, value13, sum13, value12,
            value14, sum11, sum17, sum18, sum32;
        float2 product7;

        if (EnableAnimatedSkybox && SkyAnimationEnable)
        {
            float product4 = g_direction * 0.017453294;

            value2 = sin(product4);
            value3 = cos(product4);
            value4 = frac(g_frequency * g_time.x);
            value5 = frac(g_time.x * g_frequency + 0.5);

            float factor = saturate(direction.y - g_horizon);
            float product5 = (factor * pow(factor, 0.125) - factor * 0.5) * g_speed;
            float product6 = product5 * 0.5;
            float sum7 = product5 * value4 - product6;
            float sum8 = product5 * value5 - product6;

            sum11 = value3 * sum7 + direction.x;
            sum12 = 0.0 * sum7 + sum9;
            sum13 = value2 * sum7 + direction.z;

            float2 sum14 = sum11 * direction1 + sum12 * 0.0;

            sum16 = sum14.x - sum13 * sum1;
            sum18 = sum14.y - sum13 * sum3;

            float sum19 = value3 * sum8 + direction.x;
            float sum20 = 0.0 * sum8 + sum9;
            float sum21 = value2 * sum8 + direction.z;
            float2 sum22 = sum19 * direction1 + sum20 * 0.0;
            float sum23 = sum22.x - sum21 * sum1;
            float sum24 = sum22.y - sum21 * sum3;
            float ratio1 = length(float2(sum23, sum24)) / (sum19 * product3 + sum20 - sum21 * sum2);
            float product8 = min(abs(ratio1), 1.0) * (1.0 / max(abs(ratio1), 1.0));
            float product9 = product8 * product8;
            float sum25 = product9 * (product9 * (product9 * (product9 * 0.0208351 - 0.085133) + 0.180141) - 0.3302995)
                + 0.999866;

            sum26 = product8 * sum25 + (1.0 < abs(ratio1) ? 1.5707964 - product8 * sum25 * 2.0 : 0.0);
            value8 = min(ratio1, 1.0);

            float product13 = min(abs(sum16), abs(sum18)) * (1.0 / max(abs(sum16), abs(sum18)));
            float product14 = min(abs(sum23), abs(sum24)) * (1.0 / max(abs(sum23), abs(sum24)));
            float product15 = product13 * product13;
            float product16 = product14 * product14;
            float sum29 = product15 * (product15 * (product15 * (product15 * 0.0208351 - 0.085133) + 0.180141)
                - 0.3302995) + 0.999866;
            float sum30 = product16 * (product16 * (product16 * (product16 * 0.0208351 - 0.085133) + 0.180141)
                - 0.3302995) + 0.999866;
            float product17 = product13 * sum29;
            float product18 = product14 * sum30;

            sum31 = product13 * sum29 + (abs(sum16) < abs(sum18) ? 1.5707964 - product17 * 2.0 : 0.0)
                + (sum16 < -sum16 ? -3.1415927 : 0.0);
            sum32 = product14 * sum30 + (abs(sum23) < abs(sum24) ? 1.5707964 - product18 * 2.0 : 0.0)
                + (sum23 < -sum23 ? -3.1415927 : 0.0);
            value11 = min(sum16, sum18);
            value12 = min(sum23, sum24);
            value13 = max(sum16, sum18);
            value14 = max(sum23, sum24);
        }
        else
        {
            product7 = sum9 * float2(0.0, 1.0);

            float2 sum10 = product7.x + direction.x * direction1;

            sum15 = sum10.x - direction.z * sum1;
            sum17 = sum10.y - direction.z * sum3;

            float product10 = min(abs(sum15), abs(sum17)) * (1.0 / max(abs(sum15), abs(sum17)));
            float product11 = product10 * product10;
            float sum27 = product11 * (product11 * (product11 * (product11 * 0.0208351 - 0.085133) + 0.180141)
                - 0.3302995) + 0.999866;
            float product12 = product10 * sum27;

            sum28 = product10 * sum27 + (abs(sum15) < abs(sum17) ? 1.5707964 - product12 * 2.0 : 0.0)
                + (sum15 < -sum15 ? -3.1415927 : 0.0);
            value9 = min(sum15, sum17);
            value10 = max(sum15, sum17);
        }

        float value6;

        if (EnableAnimatedSkybox && SkyAnimationEnable)
        {
            value6 = length(float2(sum16, sum18)) / (sum11 * product3 + sum12 - sum13 * sum2);
        }
        else
        {
            value6 = length(float2(sum15, sum17)) / (product7.y + 0.0 - direction.z * sum2);
        }

        float value7 = min(value6, 1.0);
        float value15;

        if (EnableAnimatedSkybox && SkyAnimationEnable)
        {
            value15 = value13 >= -value13 && value11 < -value11 ? -sum31 : sum31;
        }
        else
        {
            value15 = value9 < -value9 && value10 >= -value10 ? -sum28 : sum28;
        }

        float product22 = min(abs(value6), 1.0) * (1.0 / max(abs(value6), 1.0));
        float product23 = product22 * product22;
        float sum35 = product23 * (product23 * (product23 * (product23 * 0.0208351 - 0.085133) + 0.180141) - 0.3302995)
            + 0.999866;
        float sum36 = product22 * sum35 + (1.0 < abs(value6) ? 1.5707964 - product22 * sum35 * 2.0 : 0.0);

        value19 = frac((value15 + 3.1415925) * 0.15915494);

        if (EnableAnimatedSkybox && SkyAnimationEnable)
        {
            value21 = frac(((value14 >= -value14 && value12 < -value12 ? -sum32 : sum32) + 3.1415925) * 0.15915494);
            value23 = 1.0;
        }

        value24 = (value17 >= -value17 && value16 < -value16 ? -sum34 : sum34) * -0.15915494;
        value25 = g_world[2].x < 0.0 ? 1.0 - sum5 * 0.15915494 : sum5 * 0.15915494;

        if (EnableAnimatedSkybox && SkyAnimationEnable)
        {
            value18 = 0.5 - cos(value5 * 6.2831855) * 0.5;
        }

        value20 = frac((value7 < -value7 ? -sum36 : sum36) * 0.3183099);

        if (EnableAnimatedSkybox && SkyAnimationEnable)
        {
            value22 = frac((value8 < -value8 ? -sum26 : sum26) * 0.3183099);
        }
    }

    output.sv_position0 = float4(sum.xy, 0.0, sum.z);
    output.texcoord0 = float4(transformed.xyz + g_cameraPos.xyz, normalize(input.position0.xyz).y);
    output.texcoord1 = input.texcoord0;

    if (EnableAnimatedSkybox && SkyAnimationEnable)
    {
        output.texcoord2.xyz = float3(value4, value5, value18);
    }
    else
    {
        output.texcoord2.xyz = 0.0;
    }

    output.texcoord2.w = sum6;
    output.texcoord3.xy = float2(value19, value20);

    if (EnableAnimatedSkybox && SkyAnimationEnable)
    {
        output.texcoord3.zw = float2(value21, value22);
    }
    else
    {
        output.texcoord3.zw = 0.0;
        output.texcoord4.xy = 0.0;
    }

    if (EnableAnimatedSkybox && SkyAnimationEnable)
    {
        output.texcoord4.xy = value23;
    }

    output.texcoord4.zw = float2(value24, 0.0);
    output.texcoord5 = float4(value25, ratio, 0.0, 0.0);

    if (EnableAnimatedSkybox && SkyAnimationEnable)
    {
        output.texcoord6.xz = float2(value3, value2);
    }
    else
    {
        output.texcoord6.xz = 0.0;
    }

    output.texcoord6.yw = 0.0;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool EnableAnimatedSkybox, uniform bool OcclusionTest,
    uniform bool SkyAnimationEnable, uniform bool UseUncompressedSkybox)
{
    PS_OUTPUT output;
    float value14, factor2, factor3, blended;
    float4 diffuseMapSample, diffuseMapSample1, diffuseMapSample2;

    if (!OcclusionTest)
    {
        float3 direction = normalize(input.texcoord0.xyz - g_cameraPos.xyz);
        float sum23 = g_xBias - input.texcoord5.x;

        value14 = max(g_fogParams.m_scatterColorSunExp.w, 0.0001);
        factor2 = saturate(dot(direction, -g_sunLight.m_dir));
        factor3 = saturate((g_fogParams.m_scatterStartEnabled.z - input.texcoord0.w)
            * g_fogParams.m_scatterStartEnabled.w);

        float value7, product15, value9;

        if (EnableAnimatedSkybox && SkyAnimationEnable)
        {
            float value8, value10;

            if (0.69 < direction.y)
            {
                float value = rsqrt(dot(g_cameraDir.xz, g_cameraDir.xz));
                float product = value * 0.0;
                float2 direction1 = normalize(g_cameraDir.xz);
                float sum = value * 0.0 - direction1.y;
                float sum1 = direction1.y * 0.0 - direction1.x * 0.0;
                float sum2 = direction1.x - product;
                float factor = saturate(direction.y - g_horizon);
                float product1 = (factor * pow(factor, 0.125) - factor * 0.5) * g_speed;
                float2 sum3 = product1 * input.texcoord2.xy - product1 * 0.5;
                float sum4 = direction.y * input.texcoord2.w - input.texcoord5.y;
                float3 product2 = input.texcoord6.xyz * sum3.x;
                float sum6 = product2.y + sum4;
                float2 sum5 = product2.xz + direction.xz;
                float2 sum7 = sum5.x * direction1 + sum6 * 0.0;
                float sum8 = sum7.x - sum5.y * sum;
                float sum9 = sum7.y - sum5.y * sum2;
                float3 product3 = input.texcoord6.xyz * sum3.y;
                float sum11 = product3.y + sum4;
                float2 sum10 = product3.xz + direction.xz;
                float2 sum12 = sum10.x * direction1 + sum11 * 0.0;
                float sum13 = sum12.x - sum10.y * sum;
                float sum14 = sum12.y - sum10.y * sum2;
                float ratio = length(float2(sum8, sum9)) / (sum5.x * product + sum6 - sum5.y * sum1);
                float ratio1 = length(float2(sum13, sum14)) / (sum10.x * product + sum11 - sum10.y * sum1);
                float product4 = min(abs(ratio), 1.0) * (1.0 / max(abs(ratio), 1.0));
                float product5 = min(abs(ratio1), 1.0) * (1.0 / max(abs(ratio1), 1.0));
                float product6 = product4 * product4;
                float product7 = product5 * product5;
                float sum15 = product6 * (product6 * (product6 * (product6 * 0.0208351 - 0.085133) + 0.180141)
                    - 0.3302995) + 0.999866;
                float sum16 = product7 * (product7 * (product7 * (product7 * 0.0208351 - 0.085133) + 0.180141)
                    - 0.3302995) + 0.999866;
                float sum17 = product4 * sum15 + (1.0 < abs(ratio) ? 1.5707964 - product4 * sum15 * 2.0 : 0.0);
                float sum18 = product5 * sum16 + (1.0 < abs(ratio1) ? 1.5707964 - product5 * sum16 * 2.0 : 0.0);
                float value1 = min(ratio, 1.0);
                float value2 = min(ratio1, 1.0);
                float product8 = min(abs(sum8), abs(sum9)) * (1.0 / max(abs(sum8), abs(sum9)));
                float product9 = min(abs(sum13), abs(sum14)) * (1.0 / max(abs(sum13), abs(sum14)));
                float product10 = product8 * product8;
                float product11 = product9 * product9;
                float sum19 = product10 * (product10 * (product10 * (product10 * 0.0208351 - 0.085133) + 0.180141)
                    - 0.3302995) + 0.999866;
                float sum20 = product11 * (product11 * (product11 * (product11 * 0.0208351 - 0.085133) + 0.180141)
                    - 0.3302995) + 0.999866;
                float product12 = product8 * sum19;
                float product13 = product9 * sum20;
                float sum21 = product8 * sum19 + (abs(sum8) < abs(sum9) ? 1.5707964 - product12 * 2.0 : 0.0)
                    + (sum8 < -sum8 ? -3.1415927 : 0.0);
                float sum22 = product9 * sum20 + (abs(sum13) < abs(sum14) ? 1.5707964 - product13 * 2.0 : 0.0)
                    + (sum13 < -sum13 ? -3.1415927 : 0.0);
                float value3 = min(sum8, sum9);
                float value4 = min(sum13, sum14);
                float value5 = max(sum8, sum9);
                float value6 = max(sum13, sum14);
                bool condition = value3 < -value3;
                bool condition1 = value4 < -value4;
                float factor1 = saturate((direction.y - 0.69) * 100.0001);

                value8 = lerp(input.texcoord3.z,
                    frac(((value6 >= -value6 && condition1 ? -sum22 : sum22) + 3.1415925) * 0.15915494), factor1);
                value10 = lerp(input.texcoord3.w, frac((value2 < -value2 ? -sum18 : sum18) * 0.3183099), factor1);
                value9 = lerp(input.texcoord3.y, frac((value1 < -value1 ? -sum17 : sum17) * 0.3183099), factor1);
                value7 = lerp(input.texcoord3.x,
                    frac(((value5 >= -value5 && condition ? -sum21 : sum21) + 3.1415925) * 0.15915494), factor1);
            }
            else
            {
                value8 = input.texcoord3.z;
                value10 = input.texcoord3.w;
                value9 = input.texcoord3.y;
                value7 = input.texcoord3.x;
            }

            float value13 = frac((frac(1.0 - value8 - input.texcoord4.z) - sum23) * g_flip + g_secondLDir
                * 0.017453294);

            diffuseMapSample = tex2Dlod(diffuseSampler,
                float4(float2(g_horizontalFlip * (1.0 - value13 * 2.0) + value13, frac(g_yBias * frac(value10))), 0.0,
                0.0));
            product15 = direction.y * direction.y;
        }
        else
        {
            value7 = input.texcoord3.x;
        }

        float value11;

        if (EnableAnimatedSkybox && SkyAnimationEnable)
        {
            value11 = frac(value9);
        }
        else
        {
            value11 = frac(input.texcoord3.y);
        }

        float value12 = frac(value11 * g_yBias + -0.0);
        float value15 = frac(frac(1.0 - value7 - input.texcoord4.z) - sum23);
        float sum24 = g_horizontalFlip * (1.0 - value15 * 2.0) + value15;

        diffuseMapSample2 = tex2Dlod(diffuseSampler, float4(float2(sum24, value12), 0.0, 0.0));

        if (EnableAnimatedSkybox && SkyAnimationEnable)
        {
            float product14 = value12 * 10.0;

            blended = lerp(saturate(input.texcoord2.z * 2.0
                + tex2Dlod(g_maskMapSmlSampler, float4(float2(sum24 * 27.0, product14), 0.0, 0.0)).y - 1.0),
                input.texcoord2.z, product15);
        }
    }
    else
    {
        diffuseMapSample1 = tex2D(diffuseSampler, input.texcoord1);

        if (diffuseMapSample1.w - float(occlusionAlphaRef) * 0.003921569 < 0.0)
        {
            discard;
        }

        output.sv_target0.w = diffuseMapSample1.w;
    }

    if (!OcclusionTest)
    {
        output.sv_target0.w = 1.0;

        float3 diffuseMapXyz;

        if (!UseUncompressedSkybox)
        {
            diffuseMapXyz = exp2(diffuseMapSample2.w * 9.0) * (diffuseMapSample2.xyz * diffuseMapSample2.xyz) * 0.125;
        }
        else if (EnableAnimatedSkybox && SkyAnimationEnable)
        {
            diffuseMapXyz = lerp(diffuseMapSample2.xyz, diffuseMapSample.xyz, blended);
        }

        if (EnableAnimatedSkybox && SkyAnimationEnable && !UseUncompressedSkybox)
        {
            diffuseMapXyz = lerp(diffuseMapXyz, exp2(diffuseMapSample.w * 9.0)
                * (diffuseMapSample.xyz * diffuseMapSample.xyz) * 0.125, blended);
        }
        else if (UseUncompressedSkybox && (!EnableAnimatedSkybox || !SkyAnimationEnable))
        {
            diffuseMapXyz = diffuseMapSample2.xyz;
        }

        float3 sum25 = factor3 * factor3 * g_fogParams.m_scatterStartEnabled.y
            * (g_fogParams.m_scatterColorSunExp.xyz * pow(factor2, value14) + g_fogParams.m_colorEdgeFog.xyz
            - diffuseMapXyz * g_HDRParams.z) + diffuseMapXyz * g_HDRParams.z;

        output.sv_target0.xyz = 0.0 != g_localFogForwardEnable.x ? sum25 * g_localFogForwardParams.w
            + g_localFogForwardParams.xyz : sum25;
    }
    else if (UseUncompressedSkybox)
    {
        output.sv_target0.xyz = diffuseMapSample1.xyz;
    }
    else
    {
        output.sv_target0.xyz = exp2(diffuseMapSample1.w * 9.0) * (diffuseMapSample1.xyz * diffuseMapSample1.xyz)
            * 0.125;
    }

    return output;
}

technique Color < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = false; >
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
            DepthAccess = (g_occlusionTest) ? NONE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = (g_orthoCameraEnable) ? CCW : NONE;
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
        VertexShader = compile vs_4_0 fxo_entry0(g_enableAnimatedSkybox, g_skyAnimationEnable);
        PixelShader = compile ps_4_0 fxo_entry1(g_enableAnimatedSkybox, g_occlusionTest, g_skyAnimationEnable, g_useUncompressedSkybox);
    }
}

