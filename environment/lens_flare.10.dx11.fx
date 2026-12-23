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
    float4 g_HDRParams : HDRParams;
    float4 g_envLumMultipliers : EnvLumMultipliers;
    float4 g_gammaCorrection : GammaCorrection;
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
float4 inputTextureDRRParams;
float4 glareTextureDRRParams;
float4 g_hdrBufferDRRParams;
float4 g_lensFlareParams1;
float4 g_lensFlareParams2;
float4 g_sunTintColor;
float4 g_sunParams;
float g_glareSize;
float g_objectThreshold;
float g_temporalSunVisibility;

// --- selection variables ($Selection) ---
selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
selection TexFilterType g_mipFilter : MipFilter = LINEAR : [LINEAR, POINT, NONE];
selection TexFilterType g_minMagFilter : MinMagFilter = LINEAR : [ANISOTROPIC, LINEAR, POINT];
selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
selection bool g_useWireFrame : UseWireFrame = false : [true, false];
selection bool doubleSided < int exposed = 1; string name = "Double Sided"; string desc = "Whether the material is draw on both sides"; string groupName = "Material Settings.Params"; > = false : [true, false];
selection int srcBlend < int exposed = 1; string name = "Source Blend"; string desc = "D3D Source blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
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
selection int destBlend < int exposed = 1; string name = "Destination Blend"; string desc = "D3D Destination blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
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
selection int texAddressMode < int exposed = 1; string name = "Texture Address Mode"; string desc = "D3D Texture Address Mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Wrap', 1);
('Mirror', 2);
('Clamp', 3);"; > = 1 : [1, 2, 3];
selection bool g_glareEnabled = false : [false, true];
selection bool g_haloEnabled = false : [false, true];
selection bool g_starBurstEnabled = false : [false, true];

Texture2D g_GBufferChannel0 : GBufferChannel0;
Texture2D g_GBufferChannel1 : GBufferChannel1;
Texture2D g_GBufferChannel2 : GBufferChannel2;
Texture2D g_GBufferChannel3 : GBufferChannel3;
Texture2D g_GBufferChannel4 : GBufferChannel4;
Texture2D g_PMREM : PMREM;
Texture2D g_EnvBRDFLut : EnvBRDFLut;
Texture2D g_normalsGGXRough : NormalsGGXRough;
Texture2D g_hierarchicalZMap : HierarchicalZMap;
Texture2D g_staticDirtNormalMap : StaticDirtNormal;
Texture2D g_hammersleyLUT : HammersleyLUT;
Texture2D g_noiseMap : NoiseMap;
Texture2D g_bitwiseLUTMap : BitwiseLUTMap;
Texture2D g_speedTreeMaterialsMap : SpeedTreeMaterials;
Texture2D g_speedTreePropertyAtlas : SpeedTreeProperties;
Texture2D g_ssShadowMap : ShadowScreenSpaceMap;
Texture2D g_depthBasedEffectsTexture : DepthBasedEffectsTexture;
Texture2D g_SSRMap : SSRmap;
Texture2D g_SSRSourceMap : SSRSourcemap;
Texture2D g_decalsBuffer0 : DecalsBuffer0;
Texture2D g_decalsBuffer1 : DecalsBuffer1;
Texture2D g_decalsBuffer2 : DecalsBuffer2;
Texture2D g_decalsBuffer3 : DecalsBuffer3;
Texture2D g_decalsBufferDepth : DecalsBufferDepth;
Texture2DArray g_gpuDecalsGradientsAtlas : GpuDecalsGradients;
Texture2DArray g_defaultMicroDetailAtlas : DefaultMicroDetailAtlas;
Texture2D g_ditherTexture : DitherTexture;
Texture2D g_moments : OITMoments;
Texture2D g_opticalDepth : OITOpticalDepth;
Texture3D g_volumetricFogTexture : VolumetricFogTexture;
Texture2D g_asmIndexTexture : AsmIndexTexture;
Texture2D g_asmDistantIndexTexture : AsmDistantIndexTexture;
Texture2D g_asmDemTexture : AsmDemTexture;
Texture2D g_asmDepthAtlasTexture : AsmDepthAtlasTexture;
Texture2D g_vsmDepthAtlasTexture : VsmDepthAtlasTexture;
Texture3D g_shGrid3D : SHGrid;
Texture3D g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer g_lightIndexList : LightIndexList;
Texture2D g_forceFieldTexture : ForceFieldTexture;
Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
Texture2D g_atlasTilesHM : TerrainAtlasHM;
Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
Texture2D g_visTunnelParticlesTex : VisibilityTunnelParticlesTexture;
Texture2D g_visTunnelObjectsTex : VisibilityTunnelObjectsTexture;
Texture2DArray g_lightMaskTexture2DArray : LightMaskTexture2DArray;
Texture2D inputTexture;
Texture2D glareTexture;
Texture2D g_hdrBuffer;
Texture2D colorTexture;
Texture2D starTexture;
Texture2D sunTexture;

sampler colorSampler = sampler_state
{
    Texture = colorTexture;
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

sampler g_hdrBufferLINEARSampler = sampler_state
{
    Texture = g_hdrBuffer;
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

sampler glareTextureLINEARSampler = sampler_state
{
    Texture = glareTexture;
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

sampler inputTextureLINEARSampler = sampler_state
{
    Texture = inputTexture;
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

sampler starSampler = sampler_state
{
    Texture = starTexture;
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

sampler sunSampler = sampler_state
{
    Texture = sunTexture;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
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
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    v0.xyzw = input.position0;
    v1.xy = input.texcoord0;

    o0.xy = (v0.xyxx).xy;
    o0.zw = (float4(0.0f, 0.0f, 0.0f, 1.0f)).zw;
    precise float4 fxo_shader_fxo_precise_71 = mad(v1.yyyy, (2.0f).xxxx, (-1.0f).xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_71)).x;
    precise float4 fxo_shader_fxo_precise_186 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).yyyy / float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
    r0.y = asuint((fxo_shader_fxo_precise_186)).y;
    precise float4 fxo_shader_fxo_precise_388 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
    o1.w = (fxo_shader_fxo_precise_388).w;
    precise float4 fxo_shader_fxo_precise_496 = mad(v1.xyxx, float4(1.0f, 1.0f, 2.0f, 0.0f), float4(0.0f, 0.0f, -1.0f, 0.0f));
    o1.xyz = (fxo_shader_fxo_precise_496).xyz;
    precise float4 fxo_shader_fxo_precise_645 = mad((-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xxyz), float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx, float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz);
    r0.xzw = asuint((fxo_shader_fxo_precise_645)).xzw;
    precise float4 fxo_shader_fxo_precise_957 = asfloat(r0.zzzz) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xywx;
    r1.xyz = asuint((fxo_shader_fxo_precise_957)).xyz;
    precise float4 fxo_shader_fxo_precise_1156 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xywx, asfloat(r1.xyzx));
    r1.xyz = asuint((fxo_shader_fxo_precise_1156)).xyz;
    precise float4 fxo_shader_fxo_precise_1379 = mad(asfloat(r0.wwww), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xxyw, asfloat(r1.xxyz));
    r0.xzw = asuint((fxo_shader_fxo_precise_1379)).xzw;
    precise float4 fxo_shader_fxo_precise_1602 = asfloat(r0.xxzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xxyw;
    r0.xzw = asuint((fxo_shader_fxo_precise_1602)).xzw;
    precise float4 fxo_shader_fxo_precise_1803 = asfloat(r0.xzxx) / asfloat(r0.wwww);
    r1.xy = asuint((fxo_shader_fxo_precise_1803)).xy;
    precise float4 fxo_shader_fxo_precise_1923 = asfloat(r0.yyyy) * (-asfloat(r1.yyyy));
    r1.z = asuint((fxo_shader_fxo_precise_1923)).z;
    o2.xy = (asfloat(r1.xzxx)).xy;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyzw;
    output.texcoord1 = o2.xy;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool fxo_selection0, uniform bool fxo_selection1, uniform bool fxo_selection2)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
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

    v0.xyzw = input.sv_position0;
    v1.xyzw = input.texcoord0;
    v2.xy = input.texcoord1;

    precise float4 fxo_shader_fxo_precise_0 = (-v1.xyxy) + float4(1.0f, 1.0f, 1.0f, 1.0f);
    r0.xyzw = asuint((fxo_shader_fxo_precise_0)).xyzw;
    precise float4 fxo_shader_fxo_precise_122 = (-asfloat(r0.zwzz)) + float4(0.5f, 0.5f, 0.0f, 0.0f);
    r1.xy = asuint((fxo_shader_fxo_precise_122)).xy;
    precise float4 fxo_shader_fxo_precise_253 = asfloat(r1.xyxy) * float4(g_lensFlareParams2.x, g_lensFlareParams2.y, g_lensFlareParams2.z, g_lensFlareParams2.w).zzzz;
    r2.xyzw = asuint((fxo_shader_fxo_precise_253)).xyzw;
    r1.z = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r2.zwzz).xy).xxxx)).z;
    r1.w = asuint((asfloat((asfloat(r1.zzzz) == (0.0f).xxxx) ? 0xffffffffu : 0u))).w;
    r1.z = asuint((rsqrt(asfloat(r1.zzzz)))).z;
    precise float4 fxo_shader_fxo_precise_666 = asfloat(r1.zzzz) * asfloat(r2.zwzw);
    r3.xyzw = asuint((fxo_shader_fxo_precise_666)).xyzw;
    r3.xyzw = asuint((asuint(asfloat(r1.wwww)) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(r3.xyzw))).xyzw;
    precise float4 fxo_shader_fxo_precise_900 = float4(g_lensFlareParams2.x, g_lensFlareParams2.y, g_lensFlareParams2.z, g_lensFlareParams2.w).wwww * float4(0.005f, 0.005f, 0.01f, 0.01f);
    r4.xyzw = asuint((fxo_shader_fxo_precise_900)).xyzw;
    precise float4 fxo_shader_fxo_precise_1119 = (-float4(inputTextureDRRParams.x, inputTextureDRRParams.y, inputTextureDRRParams.z, inputTextureDRRParams.w).zwzw) + float4(1.0f, 1.0f, 1.0f, 1.0f);
    r5.xyzw = asuint((fxo_shader_fxo_precise_1119)).xyzw;
    r6.xyz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
    r1.z = asuint(((0.0f).xxxx)).z;
    while (true) {
        r1.w = asuint((float4(asint(r1.zzzz)))).w;
        r6.w = asuint((asfloat((asfloat(r1.wwww) >= (8.0f).xxxx) ? 0xffffffffu : 0u))).w;
        if (asuint((asfloat(r6.wwww)).x) != 0u) {
            break;
        }
        if (fxo_selection1 == false) {
            precise float4 fxo_shader_fxo_precise_1689 = mad(asfloat(r2.xyzw), asfloat(r1.wwww), asfloat(r0.xyzw));
            r7.xyzw = asuint((fxo_shader_fxo_precise_1689)).xyzw;
        }
        else {
            precise float4 fxo_shader_fxo_precise_1689 = mad(asfloat(r2.xyzw), asfloat(r1.wwww), asfloat(r0.zwzw));
            r7.xyzw = asuint((fxo_shader_fxo_precise_1689)).xyzw;
        }
        r7.xyzw = asuint((frac(asfloat(r7.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_1900 = (-asfloat(r7.zwzz)) + float4(0.5f, 0.5f, 0.0f, 0.0f);
        r8.xy = asuint((fxo_shader_fxo_precise_1900)).xy;
        r1.w = asuint((dot(asfloat(r8.xyxx).xy, asfloat(r8.xyxx).xy).xxxx)).w;
        r1.w = asuint((sqrt(asfloat(r1.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_2175 = asfloat(r1.wwww) * (7.0711355f).xxxx;
        r6.w = asuint((fxo_shader_fxo_precise_2175)).w;
        precise float4 fxo_shader_fxo_precise_2296 = mad((-asfloat(r1.wwww)), (1.4142271f).xxxx, (1.0f).xxxx);
        r1.w = asuint((fxo_shader_fxo_precise_2296)).w;
        precise float4 fxo_shader_fxo_precise_2437 = asfloat(r1.wwww) * asfloat(r1.wwww);
        r1.w = asuint((fxo_shader_fxo_precise_2437)).w;
        r6.w = asuint((min(asfloat(r6.wwww), (1.0f).xxxx))).w;
        precise float4 fxo_shader_fxo_precise_2626 = asfloat(r6.wwww) * asfloat(r6.wwww);
        r6.w = asuint((fxo_shader_fxo_precise_2626)).w;
        precise float4 fxo_shader_fxo_precise_2752 = asfloat(r1.wwww) * asfloat(r6.wwww);
        r1.w = asuint((fxo_shader_fxo_precise_2752)).w;
        r8.xy = asuint((min(asfloat(r5.zwzz), asfloat(r7.zwzz)))).xy;
        precise float4 fxo_shader_fxo_precise_2948 = asfloat(r8.xyxx) * float4(inputTextureDRRParams.x, inputTextureDRRParams.y, inputTextureDRRParams.z, inputTextureDRRParams.w).xyxx;
        r8.xy = asuint((fxo_shader_fxo_precise_2948)).xy;
        r8.xyzw = asuint((tex2Dlod(inputTextureLINEARSampler, float4(asfloat(r8.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        if (fxo_selection1 == false) {
            precise float4 fxo_shader_fxo_precise_3296 = mad(asfloat(r3.xyzw), asfloat(r4.xyzw), asfloat(r7.xyzw));
            r7.xyzw = asuint((fxo_shader_fxo_precise_3296)).xyzw;
        }
        else {
            precise float4 fxo_shader_fxo_precise_3296 = mad(asfloat(r3.zwzw), asfloat(r4.xyzw), asfloat(r7.xyzw));
            r7.xyzw = asuint((fxo_shader_fxo_precise_3296)).xyzw;
        }
        r7.xyzw = asuint((min(asfloat(r5.xyzw), asfloat(r7.xyzw)))).xyzw;
        precise float4 fxo_shader_fxo_precise_3524 = asfloat(r7.xyzw) * float4(inputTextureDRRParams.x, inputTextureDRRParams.y, inputTextureDRRParams.z, inputTextureDRRParams.w).xyxy;
        r7.xyzw = asuint((fxo_shader_fxo_precise_3524)).xyzw;
        r9.xyzw = asuint((tex2Dlod(inputTextureLINEARSampler, float4(asfloat(r7.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r7.xyzw = asuint((tex2Dlod(inputTextureLINEARSampler, float4(asfloat(r7.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r7.x = asuint((asfloat(r8.xxxx))).x;
        r7.y = asuint((asfloat(r9.yyyy))).y;
        precise float4 fxo_shader_fxo_precise_4091 = mad(asfloat(r7.xyzx), asfloat(r1.wwww), asfloat(r6.xyzx));
        r6.xyz = asuint((fxo_shader_fxo_precise_4091)).xyz;
        r1.z = (r1.zzzz + (1u).xxxx).z;
    }
    if (fxo_selection1 == false) {
        r0.x = asuint((dot(asfloat(r1.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).x;
        r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
    }
    else {
        r1.x = asuint((dot(asfloat(r1.xyxx).xy, asfloat(r1.xyxx).xy).xxxx)).x;
        r1.x = asuint((sqrt(asfloat(r1.xxxx)))).x;
    }
    precise float4 fxo_shader_fxo_precise_4411 = float4(g_lensFlareParams1.x, g_lensFlareParams1.y, g_lensFlareParams1.z, g_lensFlareParams1.w).zzzz * (0.7071f).xxxx;
    if (fxo_selection2 == false) {
        if (fxo_selection1 == false) {
            if (fxo_selection0 == false) {
                r0.y = asuint((fxo_shader_fxo_precise_4411)).y;
                precise float4 fxo_shader_fxo_precise_4607 = asfloat(r0.xxxx) / asfloat(r0.yyyy);
                r0.x = asuint((fxo_shader_fxo_precise_4607)).x;
                r0.xyzw = asuint((tex2D(colorSampler, asfloat(r0.xxxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_4801 = asfloat(r0.xyzx) * asfloat(r6.xyzx);
                o0.xyz = (fxo_shader_fxo_precise_4801).xyz;
            }
            else {
                r0.y = asuint((fxo_shader_fxo_precise_4411)).y;
                precise float4 fxo_shader_fxo_precise_4607 = asfloat(r0.xxxx) / asfloat(r0.yyyy);
                r0.x = asuint((fxo_shader_fxo_precise_4607)).x;
                r0.xyzw = asuint((tex2D(colorSampler, asfloat(r0.xxxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_4801 = (-float4(glareTextureDRRParams.x, glareTextureDRRParams.y, glareTextureDRRParams.z, glareTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                r1.xy = asuint((fxo_shader_fxo_precise_4801)).xy;
                r1.xy = asuint((min(asfloat(r1.xyxx), v1.xyxx))).xy;
                precise float4 fxo_shader_fxo_precise_5090 = asfloat(r1.xyxx) * float4(glareTextureDRRParams.x, glareTextureDRRParams.y, glareTextureDRRParams.z, glareTextureDRRParams.w).xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_5090)).xy;
                r1.xyzw = asuint((tex2Dlod(glareTextureLINEARSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_5426 = asfloat(r1.xyzx) * float4(g_lensFlareParams1.x, g_lensFlareParams1.y, g_lensFlareParams1.z, g_lensFlareParams1.w).yyyy;
                r1.xyz = asuint((fxo_shader_fxo_precise_5426)).xyz;
                precise float4 fxo_shader_fxo_precise_5631 = asfloat(r1.xyzx) / float4(g_lensFlareParams1.x, g_lensFlareParams1.y, g_lensFlareParams1.z, g_lensFlareParams1.w).wwww;
                r1.xyz = asuint((fxo_shader_fxo_precise_5631)).xyz;
                precise float4 fxo_shader_fxo_precise_5836 = mad(asfloat(r6.xyzx), asfloat(r0.xyzx), asfloat(r1.xyzx));
                o0.xyz = (fxo_shader_fxo_precise_5836).xyz;
            }
        }
        else {
            if (fxo_selection0 == false) {
                r1.y = asuint((fxo_shader_fxo_precise_4411)).y;
                precise float4 fxo_shader_fxo_precise_4607 = asfloat(r1.xxxx) / asfloat(r1.yyyy);
                r1.x = asuint((fxo_shader_fxo_precise_4607)).x;
                r1.xyzw = asuint((tex2D(colorSampler, asfloat(r1.xxxx).xy).xyzw)).xyzw;
                r2.xyzw = asuint((tex2D(starSampler, v1.xyxx.xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_4867 = asfloat(r2.yyyy) * float4(g_lensFlareParams2.x, g_lensFlareParams2.y, g_lensFlareParams2.z, g_lensFlareParams2.w).yyyy;
                r1.w = asuint((fxo_shader_fxo_precise_4867)).w;
                precise float4 fxo_shader_fxo_precise_5068 = mad(asfloat(r3.xyzw), float4(g_lensFlareParams2.x, g_lensFlareParams2.y, g_lensFlareParams2.z, g_lensFlareParams2.w).xxxx, asfloat(r0.xyzw));
                r0.xyzw = asuint((fxo_shader_fxo_precise_5068)).xyzw;
                r2.xy = asuint((frac(asfloat(r0.zwzz)))).xy;
                precise float4 fxo_shader_fxo_precise_5346 = (-asfloat(r2.xyxx)) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                r2.xy = asuint((fxo_shader_fxo_precise_5346)).xy;
                r2.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r2.xyxx).xy).xxxx)).x;
                r2.x = asuint((sqrt(asfloat(r2.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_5605 = asfloat(r2.xxxx) * (7.0711355f).xxxx;
                r2.y = asuint((fxo_shader_fxo_precise_5605)).y;
                precise float4 fxo_shader_fxo_precise_5718 = mad((-asfloat(r2.xxxx)), (1.4142271f).xxxx, (1.0f).xxxx);
                r2.x = asuint((fxo_shader_fxo_precise_5718)).x;
                precise float4 fxo_shader_fxo_precise_5851 = asfloat(r2.xxxx) * asfloat(r2.xxxx);
                r2.z = asuint((fxo_shader_fxo_precise_5851)).z;
                precise float4 fxo_shader_fxo_precise_5969 = asfloat(r2.zzzz) * asfloat(r2.zzzz);
                r2.z = asuint((fxo_shader_fxo_precise_5969)).z;
                r2.y = asuint((min(asfloat(r2.yyyy), (1.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_6146 = asfloat(r2.zyzz) * asfloat(r2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_6146)).xy;
                precise float4 fxo_shader_fxo_precise_6266 = asfloat(r2.yyyy) * asfloat(r2.xxxx);
                r2.x = asuint((fxo_shader_fxo_precise_6266)).x;
                r2.yz = asuint((min(asfloat(r5.zzwz), asfloat(r0.zzwz)))).yz;
                precise float4 fxo_shader_fxo_precise_6450 = asfloat(r2.yyzy) * float4(inputTextureDRRParams.x, inputTextureDRRParams.y, inputTextureDRRParams.z, inputTextureDRRParams.w).xxyx;
                r2.yz = asuint((fxo_shader_fxo_precise_6450)).yz;
                r7.xyzw = asuint((tex2Dlod(inputTextureLINEARSampler, float4(asfloat(r2.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_6786 = mad(asfloat(r3.zwzw), asfloat(r4.xyzw), asfloat(r0.xyzw));
                r0.xyzw = asuint((fxo_shader_fxo_precise_6786)).xyzw;
                r0.xyzw = asuint((min(asfloat(r5.xyzw), asfloat(r0.xyzw)))).xyzw;
                precise float4 fxo_shader_fxo_precise_7002 = asfloat(r0.xyzw) * float4(inputTextureDRRParams.x, inputTextureDRRParams.y, inputTextureDRRParams.z, inputTextureDRRParams.w).xyxy;
                r0.xyzw = asuint((fxo_shader_fxo_precise_7002)).xyzw;
                r3.xyzw = asuint((tex2Dlod(inputTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                r0.xyzw = asuint((tex2Dlod(inputTextureLINEARSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                r0.x = asuint((asfloat(r7.xxxx))).x;
                r0.y = asuint((asfloat(r3.yyyy))).y;
                precise float4 fxo_shader_fxo_precise_7545 = asfloat(r2.xxxx) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_7545)).xyz;
                precise float4 fxo_shader_fxo_precise_7667 = asfloat(r1.wwww) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_7667)).xyz;
                precise float4 fxo_shader_fxo_precise_7789 = mad(asfloat(r6.xyzx), asfloat(r1.xyzx), asfloat(r0.xyzx));
                o0.xyz = (fxo_shader_fxo_precise_7789).xyz;
            }
            else {
                r1.y = asuint((fxo_shader_fxo_precise_4411)).y;
                precise float4 fxo_shader_fxo_precise_4607 = asfloat(r1.xxxx) / asfloat(r1.yyyy);
                r1.x = asuint((fxo_shader_fxo_precise_4607)).x;
                r1.xyzw = asuint((tex2D(colorSampler, asfloat(r1.xxxx).xy).xyzw)).xyzw;
                r2.xyzw = asuint((tex2D(starSampler, v1.xyxx.xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_4867 = asfloat(r2.yyyy) * float4(g_lensFlareParams2.x, g_lensFlareParams2.y, g_lensFlareParams2.z, g_lensFlareParams2.w).yyyy;
                r1.w = asuint((fxo_shader_fxo_precise_4867)).w;
                precise float4 fxo_shader_fxo_precise_5068 = mad(asfloat(r3.xyzw), float4(g_lensFlareParams2.x, g_lensFlareParams2.y, g_lensFlareParams2.z, g_lensFlareParams2.w).xxxx, asfloat(r0.xyzw));
                r0.xyzw = asuint((fxo_shader_fxo_precise_5068)).xyzw;
                r2.xy = asuint((frac(asfloat(r0.zwzz)))).xy;
                precise float4 fxo_shader_fxo_precise_5346 = (-asfloat(r2.xyxx)) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                r2.xy = asuint((fxo_shader_fxo_precise_5346)).xy;
                r2.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r2.xyxx).xy).xxxx)).x;
                r2.x = asuint((sqrt(asfloat(r2.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_5605 = asfloat(r2.xxxx) * (7.0711355f).xxxx;
                r2.y = asuint((fxo_shader_fxo_precise_5605)).y;
                precise float4 fxo_shader_fxo_precise_5718 = mad((-asfloat(r2.xxxx)), (1.4142271f).xxxx, (1.0f).xxxx);
                r2.x = asuint((fxo_shader_fxo_precise_5718)).x;
                precise float4 fxo_shader_fxo_precise_5851 = asfloat(r2.xxxx) * asfloat(r2.xxxx);
                r2.z = asuint((fxo_shader_fxo_precise_5851)).z;
                precise float4 fxo_shader_fxo_precise_5969 = asfloat(r2.zzzz) * asfloat(r2.zzzz);
                r2.z = asuint((fxo_shader_fxo_precise_5969)).z;
                r2.y = asuint((min(asfloat(r2.yyyy), (1.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_6146 = asfloat(r2.zyzz) * asfloat(r2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_6146)).xy;
                precise float4 fxo_shader_fxo_precise_6266 = asfloat(r2.yyyy) * asfloat(r2.xxxx);
                r2.x = asuint((fxo_shader_fxo_precise_6266)).x;
                r2.yz = asuint((min(asfloat(r5.zzwz), asfloat(r0.zzwz)))).yz;
                precise float4 fxo_shader_fxo_precise_6450 = asfloat(r2.yyzy) * float4(inputTextureDRRParams.x, inputTextureDRRParams.y, inputTextureDRRParams.z, inputTextureDRRParams.w).xxyx;
                r2.yz = asuint((fxo_shader_fxo_precise_6450)).yz;
                r7.xyzw = asuint((tex2Dlod(inputTextureLINEARSampler, float4(asfloat(r2.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_6786 = mad(asfloat(r3.zwzw), asfloat(r4.xyzw), asfloat(r0.xyzw));
                r0.xyzw = asuint((fxo_shader_fxo_precise_6786)).xyzw;
                r0.xyzw = asuint((min(asfloat(r5.xyzw), asfloat(r0.xyzw)))).xyzw;
                precise float4 fxo_shader_fxo_precise_7002 = asfloat(r0.xyzw) * float4(inputTextureDRRParams.x, inputTextureDRRParams.y, inputTextureDRRParams.z, inputTextureDRRParams.w).xyxy;
                r0.xyzw = asuint((fxo_shader_fxo_precise_7002)).xyzw;
                r3.xyzw = asuint((tex2Dlod(inputTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                r0.xyzw = asuint((tex2Dlod(inputTextureLINEARSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                r0.x = asuint((asfloat(r7.xxxx))).x;
                r0.y = asuint((asfloat(r3.yyyy))).y;
                precise float4 fxo_shader_fxo_precise_7545 = asfloat(r2.xxxx) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_7545)).xyz;
                precise float4 fxo_shader_fxo_precise_7667 = asfloat(r1.wwww) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_7667)).xyz;
                precise float4 fxo_shader_fxo_precise_7789 = mad(asfloat(r6.xyzx), asfloat(r1.xyzx), asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_7789)).xyz;
                precise float4 fxo_shader_fxo_precise_7933 = (-float4(glareTextureDRRParams.x, glareTextureDRRParams.y, glareTextureDRRParams.z, glareTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                r1.xy = asuint((fxo_shader_fxo_precise_7933)).xy;
                r1.xy = asuint((min(asfloat(r1.xyxx), v1.xyxx))).xy;
                precise float4 fxo_shader_fxo_precise_8222 = asfloat(r1.xyxx) * float4(glareTextureDRRParams.x, glareTextureDRRParams.y, glareTextureDRRParams.z, glareTextureDRRParams.w).xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_8222)).xy;
                r1.xyzw = asuint((tex2Dlod(glareTextureLINEARSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_8558 = asfloat(r1.xyzx) * float4(g_lensFlareParams1.x, g_lensFlareParams1.y, g_lensFlareParams1.z, g_lensFlareParams1.w).yyyy;
                r1.xyz = asuint((fxo_shader_fxo_precise_8558)).xyz;
                precise float4 fxo_shader_fxo_precise_8763 = asfloat(r1.xyzx) / float4(g_lensFlareParams1.x, g_lensFlareParams1.y, g_lensFlareParams1.z, g_lensFlareParams1.w).wwww;
                r1.xyz = asuint((fxo_shader_fxo_precise_8763)).xyz;
                precise float4 fxo_shader_fxo_precise_8968 = asfloat(r0.xyzx) + asfloat(r1.xyzx);
                o0.xyz = (fxo_shader_fxo_precise_8968).xyz;
            }
        }
    }
    else {
        if (fxo_selection1 == false) {
            if (fxo_selection0 == false) {
                r0.y = asuint((fxo_shader_fxo_precise_4411)).y;
                precise float4 fxo_shader_fxo_precise_4607 = asfloat(r0.xxxx) / asfloat(r0.yyyy);
                r0.x = asuint((fxo_shader_fxo_precise_4607)).x;
                r0.xyzw = asuint((tex2D(colorSampler, asfloat(r0.xxxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_4801 = v1.zwzz + (-v2.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_4801)).xy;
                r0.w = asuint((max(float4(g_glareSize, g_objectThreshold, g_temporalSunVisibility, 0.0f).zzzz, (1e-04f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_5023 = asfloat(r0.wwww) * float4(g_sunParams.x, g_sunParams.y, g_sunParams.z, g_sunParams.w).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_5023)).w;
                precise float4 fxo_shader_fxo_precise_5196 = asfloat(r1.xyxx) / asfloat(r0.wwww);
                r1.xy = asuint((fxo_shader_fxo_precise_5196)).xy;
                precise float4 fxo_shader_fxo_precise_5316 = mad(asfloat(r1.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
                r1.xy = asuint((fxo_shader_fxo_precise_5316)).xy;
                r1.xyzw = asuint((tex2Dlod(sunSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_5592 = asfloat(r1.wwww) * (9.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_5592)).w;
                r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_5752 = asfloat(r1.xyzx) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_5752)).xyz;
                precise float4 fxo_shader_fxo_precise_5874 = asfloat(r0.wwww) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_5874)).xyz;
                precise float4 fxo_shader_fxo_precise_5996 = asfloat(r1.xyzx) * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_5996)).xyz;
                precise float4 fxo_shader_fxo_precise_6201 = asfloat(r1.xyzx) * float4(g_sunTintColor.x, g_sunTintColor.y, g_sunTintColor.z, g_sunTintColor.w).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_6201)).xyz;
                precise float4 fxo_shader_fxo_precise_6390 = asfloat(r1.xyzx) * float4(0.125f, 0.125f, 0.125f, 0.0f);
                r1.xyz = asuint((fxo_shader_fxo_precise_6390)).xyz;
                precise float4 fxo_shader_fxo_precise_6526 = float4(g_glareSize, g_objectThreshold, g_temporalSunVisibility, 0.0f).zzzz * float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_6526)).w;
                precise float4 fxo_shader_fxo_precise_6757 = asfloat(r0.wwww) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_6757)).xyz;
                precise float4 fxo_shader_fxo_precise_6879 = mad(asfloat(r6.xyzx), asfloat(r0.xyzx), asfloat(r1.xyzx));
                o0.xyz = (fxo_shader_fxo_precise_6879).xyz;
            }
            else {
                r0.y = asuint((fxo_shader_fxo_precise_4411)).y;
                precise float4 fxo_shader_fxo_precise_4607 = asfloat(r0.xxxx) / asfloat(r0.yyyy);
                r0.x = asuint((fxo_shader_fxo_precise_4607)).x;
                r0.xyzw = asuint((tex2D(colorSampler, asfloat(r0.xxxx).xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_4801 = v1.zwzz + (-v2.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_4801)).xy;
                r0.w = asuint((max(float4(g_glareSize, g_objectThreshold, g_temporalSunVisibility, 0.0f).zzzz, (1e-04f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_5023 = asfloat(r0.wwww) * float4(g_sunParams.x, g_sunParams.y, g_sunParams.z, g_sunParams.w).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_5023)).w;
                precise float4 fxo_shader_fxo_precise_5196 = asfloat(r1.xyxx) / asfloat(r0.wwww);
                r1.xy = asuint((fxo_shader_fxo_precise_5196)).xy;
                precise float4 fxo_shader_fxo_precise_5316 = mad(asfloat(r1.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
                r1.xy = asuint((fxo_shader_fxo_precise_5316)).xy;
                r1.xyzw = asuint((tex2Dlod(sunSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_5592 = asfloat(r1.wwww) * (9.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_5592)).w;
                r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_5752 = asfloat(r1.xyzx) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_5752)).xyz;
                precise float4 fxo_shader_fxo_precise_5874 = asfloat(r0.wwww) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_5874)).xyz;
                precise float4 fxo_shader_fxo_precise_5996 = asfloat(r1.xyzx) * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_5996)).xyz;
                precise float4 fxo_shader_fxo_precise_6201 = asfloat(r1.xyzx) * float4(g_sunTintColor.x, g_sunTintColor.y, g_sunTintColor.z, g_sunTintColor.w).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_6201)).xyz;
                precise float4 fxo_shader_fxo_precise_6390 = asfloat(r1.xyzx) * float4(0.125f, 0.125f, 0.125f, 0.0f);
                r1.xyz = asuint((fxo_shader_fxo_precise_6390)).xyz;
                precise float4 fxo_shader_fxo_precise_6526 = float4(g_glareSize, g_objectThreshold, g_temporalSunVisibility, 0.0f).zzzz * float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_6526)).w;
                precise float4 fxo_shader_fxo_precise_6757 = asfloat(r0.wwww) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_6757)).xyz;
                precise float4 fxo_shader_fxo_precise_6879 = mad(asfloat(r6.xyzx), asfloat(r0.xyzx), asfloat(r1.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_6879)).xyz;
                precise float4 fxo_shader_fxo_precise_7023 = (-float4(glareTextureDRRParams.x, glareTextureDRRParams.y, glareTextureDRRParams.z, glareTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                r1.xy = asuint((fxo_shader_fxo_precise_7023)).xy;
                r1.xy = asuint((min(asfloat(r1.xyxx), v1.xyxx))).xy;
                precise float4 fxo_shader_fxo_precise_7312 = asfloat(r1.xyxx) * float4(glareTextureDRRParams.x, glareTextureDRRParams.y, glareTextureDRRParams.z, glareTextureDRRParams.w).xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_7312)).xy;
                r1.xyzw = asuint((tex2Dlod(glareTextureLINEARSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_7648 = asfloat(r1.xyzx) * float4(g_lensFlareParams1.x, g_lensFlareParams1.y, g_lensFlareParams1.z, g_lensFlareParams1.w).yyyy;
                r1.xyz = asuint((fxo_shader_fxo_precise_7648)).xyz;
                precise float4 fxo_shader_fxo_precise_7853 = asfloat(r1.xyzx) / float4(g_lensFlareParams1.x, g_lensFlareParams1.y, g_lensFlareParams1.z, g_lensFlareParams1.w).wwww;
                r1.xyz = asuint((fxo_shader_fxo_precise_7853)).xyz;
                precise float4 fxo_shader_fxo_precise_8058 = asfloat(r0.xyzx) + asfloat(r1.xyzx);
                o0.xyz = (fxo_shader_fxo_precise_8058).xyz;
            }
        }
        else {
            if (fxo_selection0 == false) {
                r1.y = asuint((fxo_shader_fxo_precise_4411)).y;
                precise float4 fxo_shader_fxo_precise_4607 = asfloat(r1.xxxx) / asfloat(r1.yyyy);
                r1.x = asuint((fxo_shader_fxo_precise_4607)).x;
                r1.xyzw = asuint((tex2D(colorSampler, asfloat(r1.xxxx).xy).xyzw)).xyzw;
                r2.xyzw = asuint((tex2D(starSampler, v1.xyxx.xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_4867 = asfloat(r2.yyyy) * float4(g_lensFlareParams2.x, g_lensFlareParams2.y, g_lensFlareParams2.z, g_lensFlareParams2.w).yyyy;
                r1.w = asuint((fxo_shader_fxo_precise_4867)).w;
                precise float4 fxo_shader_fxo_precise_5068 = mad(asfloat(r3.xyzw), float4(g_lensFlareParams2.x, g_lensFlareParams2.y, g_lensFlareParams2.z, g_lensFlareParams2.w).xxxx, asfloat(r0.xyzw));
                r0.xyzw = asuint((fxo_shader_fxo_precise_5068)).xyzw;
                r2.xy = asuint((frac(asfloat(r0.zwzz)))).xy;
                precise float4 fxo_shader_fxo_precise_5346 = (-asfloat(r2.xyxx)) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                r2.xy = asuint((fxo_shader_fxo_precise_5346)).xy;
                r2.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r2.xyxx).xy).xxxx)).x;
                r2.x = asuint((sqrt(asfloat(r2.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_5605 = asfloat(r2.xxxx) * (7.0711355f).xxxx;
                r2.y = asuint((fxo_shader_fxo_precise_5605)).y;
                precise float4 fxo_shader_fxo_precise_5718 = mad((-asfloat(r2.xxxx)), (1.4142271f).xxxx, (1.0f).xxxx);
                r2.x = asuint((fxo_shader_fxo_precise_5718)).x;
                precise float4 fxo_shader_fxo_precise_5851 = asfloat(r2.xxxx) * asfloat(r2.xxxx);
                r2.z = asuint((fxo_shader_fxo_precise_5851)).z;
                precise float4 fxo_shader_fxo_precise_5969 = asfloat(r2.zzzz) * asfloat(r2.zzzz);
                r2.z = asuint((fxo_shader_fxo_precise_5969)).z;
                r2.y = asuint((min(asfloat(r2.yyyy), (1.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_6146 = asfloat(r2.zyzz) * asfloat(r2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_6146)).xy;
                precise float4 fxo_shader_fxo_precise_6266 = asfloat(r2.yyyy) * asfloat(r2.xxxx);
                r2.x = asuint((fxo_shader_fxo_precise_6266)).x;
                r2.yz = asuint((min(asfloat(r5.zzwz), asfloat(r0.zzwz)))).yz;
                precise float4 fxo_shader_fxo_precise_6450 = asfloat(r2.yyzy) * float4(inputTextureDRRParams.x, inputTextureDRRParams.y, inputTextureDRRParams.z, inputTextureDRRParams.w).xxyx;
                r2.yz = asuint((fxo_shader_fxo_precise_6450)).yz;
                r7.xyzw = asuint((tex2Dlod(inputTextureLINEARSampler, float4(asfloat(r2.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_6786 = mad(asfloat(r3.zwzw), asfloat(r4.xyzw), asfloat(r0.xyzw));
                r0.xyzw = asuint((fxo_shader_fxo_precise_6786)).xyzw;
                r0.xyzw = asuint((min(asfloat(r5.xyzw), asfloat(r0.xyzw)))).xyzw;
                precise float4 fxo_shader_fxo_precise_7002 = asfloat(r0.xyzw) * float4(inputTextureDRRParams.x, inputTextureDRRParams.y, inputTextureDRRParams.z, inputTextureDRRParams.w).xyxy;
                r0.xyzw = asuint((fxo_shader_fxo_precise_7002)).xyzw;
                r3.xyzw = asuint((tex2Dlod(inputTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                r0.xyzw = asuint((tex2Dlod(inputTextureLINEARSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                r0.x = asuint((asfloat(r7.xxxx))).x;
                r0.y = asuint((asfloat(r3.yyyy))).y;
                precise float4 fxo_shader_fxo_precise_7545 = asfloat(r2.xxxx) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_7545)).xyz;
                precise float4 fxo_shader_fxo_precise_7667 = asfloat(r1.wwww) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_7667)).xyz;
                precise float4 fxo_shader_fxo_precise_7789 = mad(asfloat(r6.xyzx), asfloat(r1.xyzx), asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_7789)).xyz;
                precise float4 fxo_shader_fxo_precise_7933 = v1.zwzz + (-v2.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_7933)).xy;
                r0.w = asuint((max(float4(g_glareSize, g_objectThreshold, g_temporalSunVisibility, 0.0f).zzzz, (1e-04f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_8155 = asfloat(r0.wwww) * float4(g_sunParams.x, g_sunParams.y, g_sunParams.z, g_sunParams.w).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_8155)).w;
                precise float4 fxo_shader_fxo_precise_8328 = asfloat(r1.xyxx) / asfloat(r0.wwww);
                r1.xy = asuint((fxo_shader_fxo_precise_8328)).xy;
                precise float4 fxo_shader_fxo_precise_8448 = mad(asfloat(r1.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
                r1.xy = asuint((fxo_shader_fxo_precise_8448)).xy;
                r1.xyzw = asuint((tex2Dlod(sunSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_8724 = asfloat(r1.wwww) * (9.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_8724)).w;
                r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_8884 = asfloat(r1.xyzx) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_8884)).xyz;
                precise float4 fxo_shader_fxo_precise_9006 = asfloat(r0.wwww) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_9006)).xyz;
                precise float4 fxo_shader_fxo_precise_9128 = asfloat(r1.xyzx) * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_9128)).xyz;
                precise float4 fxo_shader_fxo_precise_9333 = asfloat(r1.xyzx) * float4(g_sunTintColor.x, g_sunTintColor.y, g_sunTintColor.z, g_sunTintColor.w).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_9333)).xyz;
                precise float4 fxo_shader_fxo_precise_9522 = asfloat(r1.xyzx) * float4(0.125f, 0.125f, 0.125f, 0.0f);
                r1.xyz = asuint((fxo_shader_fxo_precise_9522)).xyz;
                precise float4 fxo_shader_fxo_precise_9658 = float4(g_glareSize, g_objectThreshold, g_temporalSunVisibility, 0.0f).zzzz * float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_9658)).w;
                precise float4 fxo_shader_fxo_precise_9889 = mad(asfloat(r1.xyzx), asfloat(r0.wwww), asfloat(r0.xyzx));
                o0.xyz = (fxo_shader_fxo_precise_9889).xyz;
            }
            else {
                r1.y = asuint((fxo_shader_fxo_precise_4411)).y;
                precise float4 fxo_shader_fxo_precise_4607 = asfloat(r1.xxxx) / asfloat(r1.yyyy);
                r1.x = asuint((fxo_shader_fxo_precise_4607)).x;
                r1.xyzw = asuint((tex2D(colorSampler, asfloat(r1.xxxx).xy).xyzw)).xyzw;
                r2.xyzw = asuint((tex2D(starSampler, v1.xyxx.xy).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_4867 = asfloat(r2.yyyy) * float4(g_lensFlareParams2.x, g_lensFlareParams2.y, g_lensFlareParams2.z, g_lensFlareParams2.w).yyyy;
                r1.w = asuint((fxo_shader_fxo_precise_4867)).w;
                precise float4 fxo_shader_fxo_precise_5068 = mad(asfloat(r3.xyzw), float4(g_lensFlareParams2.x, g_lensFlareParams2.y, g_lensFlareParams2.z, g_lensFlareParams2.w).xxxx, asfloat(r0.xyzw));
                r0.xyzw = asuint((fxo_shader_fxo_precise_5068)).xyzw;
                r2.xy = asuint((frac(asfloat(r0.zwzz)))).xy;
                precise float4 fxo_shader_fxo_precise_5346 = (-asfloat(r2.xyxx)) + float4(0.5f, 0.5f, 0.0f, 0.0f);
                r2.xy = asuint((fxo_shader_fxo_precise_5346)).xy;
                r2.x = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r2.xyxx).xy).xxxx)).x;
                r2.x = asuint((sqrt(asfloat(r2.xxxx)))).x;
                precise float4 fxo_shader_fxo_precise_5605 = asfloat(r2.xxxx) * (7.0711355f).xxxx;
                r2.y = asuint((fxo_shader_fxo_precise_5605)).y;
                precise float4 fxo_shader_fxo_precise_5718 = mad((-asfloat(r2.xxxx)), (1.4142271f).xxxx, (1.0f).xxxx);
                r2.x = asuint((fxo_shader_fxo_precise_5718)).x;
                precise float4 fxo_shader_fxo_precise_5851 = asfloat(r2.xxxx) * asfloat(r2.xxxx);
                r2.z = asuint((fxo_shader_fxo_precise_5851)).z;
                precise float4 fxo_shader_fxo_precise_5969 = asfloat(r2.zzzz) * asfloat(r2.zzzz);
                r2.z = asuint((fxo_shader_fxo_precise_5969)).z;
                r2.y = asuint((min(asfloat(r2.yyyy), (1.0f).xxxx))).y;
                precise float4 fxo_shader_fxo_precise_6146 = asfloat(r2.zyzz) * asfloat(r2.xyxx);
                r2.xy = asuint((fxo_shader_fxo_precise_6146)).xy;
                precise float4 fxo_shader_fxo_precise_6266 = asfloat(r2.yyyy) * asfloat(r2.xxxx);
                r2.x = asuint((fxo_shader_fxo_precise_6266)).x;
                r2.yz = asuint((min(asfloat(r5.zzwz), asfloat(r0.zzwz)))).yz;
                precise float4 fxo_shader_fxo_precise_6450 = asfloat(r2.yyzy) * float4(inputTextureDRRParams.x, inputTextureDRRParams.y, inputTextureDRRParams.z, inputTextureDRRParams.w).xxyx;
                r2.yz = asuint((fxo_shader_fxo_precise_6450)).yz;
                r7.xyzw = asuint((tex2Dlod(inputTextureLINEARSampler, float4(asfloat(r2.yzyy).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_6786 = mad(asfloat(r3.zwzw), asfloat(r4.xyzw), asfloat(r0.xyzw));
                r0.xyzw = asuint((fxo_shader_fxo_precise_6786)).xyzw;
                r0.xyzw = asuint((min(asfloat(r5.xyzw), asfloat(r0.xyzw)))).xyzw;
                precise float4 fxo_shader_fxo_precise_7002 = asfloat(r0.xyzw) * float4(inputTextureDRRParams.x, inputTextureDRRParams.y, inputTextureDRRParams.z, inputTextureDRRParams.w).xyxy;
                r0.xyzw = asuint((fxo_shader_fxo_precise_7002)).xyzw;
                r3.xyzw = asuint((tex2Dlod(inputTextureLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                r0.xyzw = asuint((tex2Dlod(inputTextureLINEARSampler, float4(asfloat(r0.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                r0.x = asuint((asfloat(r7.xxxx))).x;
                r0.y = asuint((asfloat(r3.yyyy))).y;
                precise float4 fxo_shader_fxo_precise_7545 = asfloat(r2.xxxx) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_7545)).xyz;
                precise float4 fxo_shader_fxo_precise_7667 = asfloat(r1.wwww) * asfloat(r0.xyzx);
                r0.xyz = asuint((fxo_shader_fxo_precise_7667)).xyz;
                precise float4 fxo_shader_fxo_precise_7789 = mad(asfloat(r6.xyzx), asfloat(r1.xyzx), asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_7789)).xyz;
                precise float4 fxo_shader_fxo_precise_7933 = v1.zwzz + (-v2.xyxx);
                r1.xy = asuint((fxo_shader_fxo_precise_7933)).xy;
                r0.w = asuint((max(float4(g_glareSize, g_objectThreshold, g_temporalSunVisibility, 0.0f).zzzz, (1e-04f).xxxx))).w;
                precise float4 fxo_shader_fxo_precise_8155 = asfloat(r0.wwww) * float4(g_sunParams.x, g_sunParams.y, g_sunParams.z, g_sunParams.w).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_8155)).w;
                precise float4 fxo_shader_fxo_precise_8328 = asfloat(r1.xyxx) / asfloat(r0.wwww);
                r1.xy = asuint((fxo_shader_fxo_precise_8328)).xy;
                precise float4 fxo_shader_fxo_precise_8448 = mad(asfloat(r1.xyxx), float4(0.5f, 0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
                r1.xy = asuint((fxo_shader_fxo_precise_8448)).xy;
                r1.xyzw = asuint((tex2Dlod(sunSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_8724 = asfloat(r1.wwww) * (9.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_8724)).w;
                r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
                precise float4 fxo_shader_fxo_precise_8884 = asfloat(r1.xyzx) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_8884)).xyz;
                precise float4 fxo_shader_fxo_precise_9006 = asfloat(r0.wwww) * asfloat(r1.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_9006)).xyz;
                precise float4 fxo_shader_fxo_precise_9128 = asfloat(r1.xyzx) * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_9128)).xyz;
                precise float4 fxo_shader_fxo_precise_9333 = asfloat(r1.xyzx) * float4(g_sunTintColor.x, g_sunTintColor.y, g_sunTintColor.z, g_sunTintColor.w).xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_9333)).xyz;
                precise float4 fxo_shader_fxo_precise_9522 = asfloat(r1.xyzx) * float4(0.125f, 0.125f, 0.125f, 0.0f);
                r1.xyz = asuint((fxo_shader_fxo_precise_9522)).xyz;
                precise float4 fxo_shader_fxo_precise_9658 = float4(g_glareSize, g_objectThreshold, g_temporalSunVisibility, 0.0f).zzzz * float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_9658)).w;
                precise float4 fxo_shader_fxo_precise_9889 = mad(asfloat(r1.xyzx), asfloat(r0.wwww), asfloat(r0.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_9889)).xyz;
                precise float4 fxo_shader_fxo_precise_10033 = (-float4(glareTextureDRRParams.x, glareTextureDRRParams.y, glareTextureDRRParams.z, glareTextureDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
                r1.xy = asuint((fxo_shader_fxo_precise_10033)).xy;
                r1.xy = asuint((min(asfloat(r1.xyxx), v1.xyxx))).xy;
                precise float4 fxo_shader_fxo_precise_10324 = asfloat(r1.xyxx) * float4(glareTextureDRRParams.x, glareTextureDRRParams.y, glareTextureDRRParams.z, glareTextureDRRParams.w).xyxx;
                r1.xy = asuint((fxo_shader_fxo_precise_10324)).xy;
                r1.xyzw = asuint((tex2Dlod(glareTextureLINEARSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
                precise float4 fxo_shader_fxo_precise_10662 = asfloat(r1.xyzx) * float4(g_lensFlareParams1.x, g_lensFlareParams1.y, g_lensFlareParams1.z, g_lensFlareParams1.w).yyyy;
                r1.xyz = asuint((fxo_shader_fxo_precise_10662)).xyz;
                precise float4 fxo_shader_fxo_precise_10869 = asfloat(r1.xyzx) / float4(g_lensFlareParams1.x, g_lensFlareParams1.y, g_lensFlareParams1.z, g_lensFlareParams1.w).wwww;
                r1.xyz = asuint((fxo_shader_fxo_precise_10869)).xyz;
                precise float4 fxo_shader_fxo_precise_11076 = asfloat(r0.xyzx) + asfloat(r1.xyzx);
                o0.xyz = (fxo_shader_fxo_precise_11076).xyz;
            }
        }
    }
    o0.w = ((1.0f).xxxx).w;
    output.sv_target0 = o0.xyzw;
    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    float4 fxo_shader_fxo_cb_1[74];
    fxo_shader_fxo_cb_1[0] = float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]);
    fxo_shader_fxo_cb_1[1] = float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]);
    fxo_shader_fxo_cb_1[2] = float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]);
    fxo_shader_fxo_cb_1[3] = float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]);
    fxo_shader_fxo_cb_1[4] = float4(g_invViewMat[0][0], g_invViewMat[0][1], g_invViewMat[0][2], g_invViewMat[0][3]);
    fxo_shader_fxo_cb_1[5] = float4(g_invViewMat[1][0], g_invViewMat[1][1], g_invViewMat[1][2], g_invViewMat[1][3]);
    fxo_shader_fxo_cb_1[6] = float4(g_invViewMat[2][0], g_invViewMat[2][1], g_invViewMat[2][2], g_invViewMat[2][3]);
    fxo_shader_fxo_cb_1[7] = float4(g_invViewMat[3][0], g_invViewMat[3][1], g_invViewMat[3][2], g_invViewMat[3][3]);
    fxo_shader_fxo_cb_1[8] = float4(g_projMat[0][0], g_projMat[0][1], g_projMat[0][2], g_projMat[0][3]);
    fxo_shader_fxo_cb_1[9] = float4(g_projMat[1][0], g_projMat[1][1], g_projMat[1][2], g_projMat[1][3]);
    fxo_shader_fxo_cb_1[10] = float4(g_projMat[2][0], g_projMat[2][1], g_projMat[2][2], g_projMat[2][3]);
    fxo_shader_fxo_cb_1[11] = float4(g_projMat[3][0], g_projMat[3][1], g_projMat[3][2], g_projMat[3][3]);
    fxo_shader_fxo_cb_1[12] = float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]);
    fxo_shader_fxo_cb_1[13] = float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]);
    fxo_shader_fxo_cb_1[14] = float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]);
    fxo_shader_fxo_cb_1[15] = float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]);
    fxo_shader_fxo_cb_1[16] = float4(g_invViewProjMat[0][0], g_invViewProjMat[0][1], g_invViewProjMat[0][2], g_invViewProjMat[0][3]);
    fxo_shader_fxo_cb_1[17] = float4(g_invViewProjMat[1][0], g_invViewProjMat[1][1], g_invViewProjMat[1][2], g_invViewProjMat[1][3]);
    fxo_shader_fxo_cb_1[18] = float4(g_invViewProjMat[2][0], g_invViewProjMat[2][1], g_invViewProjMat[2][2], g_invViewProjMat[2][3]);
    fxo_shader_fxo_cb_1[19] = float4(g_invViewProjMat[3][0], g_invViewProjMat[3][1], g_invViewProjMat[3][2], g_invViewProjMat[3][3]);
    fxo_shader_fxo_cb_1[20] = float4(g_lastViewProjMat[0][0], g_lastViewProjMat[0][1], g_lastViewProjMat[0][2], g_lastViewProjMat[0][3]);
    fxo_shader_fxo_cb_1[21] = float4(g_lastViewProjMat[1][0], g_lastViewProjMat[1][1], g_lastViewProjMat[1][2], g_lastViewProjMat[1][3]);
    fxo_shader_fxo_cb_1[22] = float4(g_lastViewProjMat[2][0], g_lastViewProjMat[2][1], g_lastViewProjMat[2][2], g_lastViewProjMat[2][3]);
    fxo_shader_fxo_cb_1[23] = float4(g_lastViewProjMat[3][0], g_lastViewProjMat[3][1], g_lastViewProjMat[3][2], g_lastViewProjMat[3][3]);
    fxo_shader_fxo_cb_1[24] = float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]);
    fxo_shader_fxo_cb_1[25] = float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]);
    fxo_shader_fxo_cb_1[26] = float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]);
    fxo_shader_fxo_cb_1[27] = float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]);
    fxo_shader_fxo_cb_1[28] = float4(g_jitteredProjMat[0][0], g_jitteredProjMat[0][1], g_jitteredProjMat[0][2], g_jitteredProjMat[0][3]);
    fxo_shader_fxo_cb_1[29] = float4(g_jitteredProjMat[1][0], g_jitteredProjMat[1][1], g_jitteredProjMat[1][2], g_jitteredProjMat[1][3]);
    fxo_shader_fxo_cb_1[30] = float4(g_jitteredProjMat[2][0], g_jitteredProjMat[2][1], g_jitteredProjMat[2][2], g_jitteredProjMat[2][3]);
    fxo_shader_fxo_cb_1[31] = float4(g_jitteredProjMat[3][0], g_jitteredProjMat[3][1], g_jitteredProjMat[3][2], g_jitteredProjMat[3][3]);
    fxo_shader_fxo_cb_1[32] = float4(g_environmentMat[0][0], g_environmentMat[0][1], g_environmentMat[0][2], g_environmentMat[0][3]);
    fxo_shader_fxo_cb_1[33] = float4(g_environmentMat[1][0], g_environmentMat[1][1], g_environmentMat[1][2], g_environmentMat[1][3]);
    fxo_shader_fxo_cb_1[34] = float4(g_environmentMat[2][0], g_environmentMat[2][1], g_environmentMat[2][2], g_environmentMat[2][3]);
    fxo_shader_fxo_cb_1[35] = float4(g_environmentMat[3][0], g_environmentMat[3][1], g_environmentMat[3][2], g_environmentMat[3][3]);
    fxo_shader_fxo_cb_1[36] = float4(g_cameraDirsWS[0][0], g_cameraDirsWS[0][1], g_cameraDirsWS[0][2], g_cameraDirsWS[0][3]);
    fxo_shader_fxo_cb_1[37] = float4(g_cameraDirsWS[1][0], g_cameraDirsWS[1][1], g_cameraDirsWS[1][2], g_cameraDirsWS[1][3]);
    fxo_shader_fxo_cb_1[38] = float4(g_cameraDirsWS[2][0], g_cameraDirsWS[2][1], g_cameraDirsWS[2][2], g_cameraDirsWS[2][3]);
    fxo_shader_fxo_cb_1[39] = float4(g_cameraDirsWS[3][0], g_cameraDirsWS[3][1], g_cameraDirsWS[3][2], g_cameraDirsWS[3][3]);
    fxo_shader_fxo_cb_1[40] = float4(g_cameraDirsVS[0][0], g_cameraDirsVS[0][1], g_cameraDirsVS[0][2], g_cameraDirsVS[0][3]);
    fxo_shader_fxo_cb_1[41] = float4(g_cameraDirsVS[1][0], g_cameraDirsVS[1][1], g_cameraDirsVS[1][2], g_cameraDirsVS[1][3]);
    fxo_shader_fxo_cb_1[42] = float4(g_cameraDirsVS[2][0], g_cameraDirsVS[2][1], g_cameraDirsVS[2][2], g_cameraDirsVS[2][3]);
    fxo_shader_fxo_cb_1[43] = float4(g_cameraDirsVS[3][0], g_cameraDirsVS[3][1], g_cameraDirsVS[3][2], g_cameraDirsVS[3][3]);
    fxo_shader_fxo_cb_1[44] = float4(g_asmDistantIndexTexMat[0][0], g_asmDistantIndexTexMat[0][1], g_asmDistantIndexTexMat[0][2], g_asmDistantIndexTexMat[0][3]);
    fxo_shader_fxo_cb_1[45] = float4(g_asmDistantIndexTexMat[1][0], g_asmDistantIndexTexMat[1][1], g_asmDistantIndexTexMat[1][2], g_asmDistantIndexTexMat[1][3]);
    fxo_shader_fxo_cb_1[46] = float4(g_asmDistantIndexTexMat[2][0], g_asmDistantIndexTexMat[2][1], g_asmDistantIndexTexMat[2][2], g_asmDistantIndexTexMat[2][3]);
    fxo_shader_fxo_cb_1[47] = float4(g_asmDistantIndexTexMat[3][0], g_asmDistantIndexTexMat[3][1], g_asmDistantIndexTexMat[3][2], g_asmDistantIndexTexMat[3][3]);
    fxo_shader_fxo_cb_1[48] = float4(g_asmIndexTexMat[0][0], g_asmIndexTexMat[0][1], g_asmIndexTexMat[0][2], g_asmIndexTexMat[0][3]);
    fxo_shader_fxo_cb_1[49] = float4(g_asmIndexTexMat[1][0], g_asmIndexTexMat[1][1], g_asmIndexTexMat[1][2], g_asmIndexTexMat[1][3]);
    fxo_shader_fxo_cb_1[50] = float4(g_asmIndexTexMat[2][0], g_asmIndexTexMat[2][1], g_asmIndexTexMat[2][2], g_asmIndexTexMat[2][3]);
    fxo_shader_fxo_cb_1[51] = float4(g_asmIndexTexMat[3][0], g_asmIndexTexMat[3][1], g_asmIndexTexMat[3][2], g_asmIndexTexMat[3][3]);
    fxo_shader_fxo_cb_1[52] = float4(g_asmInvDistantIndexTexMat[0][0], g_asmInvDistantIndexTexMat[0][1], g_asmInvDistantIndexTexMat[0][2], g_asmInvDistantIndexTexMat[0][3]);
    fxo_shader_fxo_cb_1[53] = float4(g_asmInvDistantIndexTexMat[1][0], g_asmInvDistantIndexTexMat[1][1], g_asmInvDistantIndexTexMat[1][2], g_asmInvDistantIndexTexMat[1][3]);
    fxo_shader_fxo_cb_1[54] = float4(g_asmInvDistantIndexTexMat[2][0], g_asmInvDistantIndexTexMat[2][1], g_asmInvDistantIndexTexMat[2][2], g_asmInvDistantIndexTexMat[2][3]);
    fxo_shader_fxo_cb_1[55] = float4(g_asmInvDistantIndexTexMat[3][0], g_asmInvDistantIndexTexMat[3][1], g_asmInvDistantIndexTexMat[3][2], g_asmInvDistantIndexTexMat[3][3]);
    fxo_shader_fxo_cb_1[56] = float4(g_asmInvIndexTexMat[0][0], g_asmInvIndexTexMat[0][1], g_asmInvIndexTexMat[0][2], g_asmInvIndexTexMat[0][3]);
    fxo_shader_fxo_cb_1[57] = float4(g_asmInvIndexTexMat[1][0], g_asmInvIndexTexMat[1][1], g_asmInvIndexTexMat[1][2], g_asmInvIndexTexMat[1][3]);
    fxo_shader_fxo_cb_1[58] = float4(g_asmInvIndexTexMat[2][0], g_asmInvIndexTexMat[2][1], g_asmInvIndexTexMat[2][2], g_asmInvIndexTexMat[2][3]);
    fxo_shader_fxo_cb_1[59] = float4(g_asmInvIndexTexMat[3][0], g_asmInvIndexTexMat[3][1], g_asmInvIndexTexMat[3][2], g_asmInvIndexTexMat[3][3]);
    fxo_shader_fxo_cb_1[60] = float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]);
    fxo_shader_fxo_cb_1[61] = float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]);
    fxo_shader_fxo_cb_1[62] = float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]);
    fxo_shader_fxo_cb_1[63] = float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]);
    fxo_shader_fxo_cb_1[64] = float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w);
    fxo_shader_fxo_cb_1[65] = float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w);
    fxo_shader_fxo_cb_1[66] = float4(g_lastCameraPos.x, g_lastCameraPos.y, g_lastCameraPos.z, g_lastCameraPos.w);
    fxo_shader_fxo_cb_1[67] = float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w);
    fxo_shader_fxo_cb_1[68] = float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f);
    fxo_shader_fxo_cb_1[69] = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
    fxo_shader_fxo_cb_1[70] = float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w);
    fxo_shader_fxo_cb_1[71] = float4(g_shadowAlgoParams.x, g_shadowAlgoParams.y, g_shadowAlgoParams.z, g_shadowAlgoParams.w);
    fxo_shader_fxo_cb_1[72] = float4(g_clipPlane.x, g_clipPlane.y, g_clipPlane.z, g_clipPlane.w);
    fxo_shader_fxo_cb_1[73] = float4(asfloat((g_clipPlaneEnable) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f);

    v0.xyzw = input.position0;
    v1.xy = input.texcoord0;

    o0.xy = (v0.xyxx).xy;
    o0.zw = (float4(0.0f, 0.0f, 0.0f, 1.0f)).zw;
    precise float4 fxo_shader_fxo_precise_71 = (-float4(g_cameraDirsWS[0][0], g_cameraDirsWS[0][1], g_cameraDirsWS[0][2], g_cameraDirsWS[0][3]).xyzx) + float4(g_cameraDirsWS[1][0], g_cameraDirsWS[1][1], g_cameraDirsWS[1][2], g_cameraDirsWS[1][3]).xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_71)).xyz;
    precise float4 fxo_shader_fxo_precise_358 = asfloat(r0.xyzx) * float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).yyyy;
    r0.xyz = asuint((fxo_shader_fxo_precise_358)).xyz;
    precise float4 fxo_shader_fxo_precise_533 = (-float4(g_cameraDirsWS[0][0], g_cameraDirsWS[0][1], g_cameraDirsWS[0][2], g_cameraDirsWS[0][3]).xyzx) + float4(g_cameraDirsWS[2][0], g_cameraDirsWS[2][1], g_cameraDirsWS[2][2], g_cameraDirsWS[2][3]).xyzx;
    r1.xyz = asuint((fxo_shader_fxo_precise_533)).xyz;
    precise float4 fxo_shader_fxo_precise_822 = mad(asfloat(r1.xyzx), float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxxx, asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_822)).xyz;
    r0.w = asuint((asfloat(uint4(v0.zzzz)))).w;
    precise float4 fxo_shader_fxo_precise_1067 = (-asfloat(r0.xyzx)) + fxo_shader_fxo_cb_1[(36 + asuint((asfloat(r0.wwww)).x))].xyzx;
    o1.xyz = (fxo_shader_fxo_precise_1067).xyz;
    o2.xy = (v1.xyxx).xy;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyz;
    output.texcoord1 = o2.xy;
    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    static const float4 fxo_icb_11[3] =
    {
        asfloat(uint4(1060439169u, 3207922817u, 0u, 0u)),
        asfloat(uint4(1064781113u, 1048867924u, 0u, 0u)),
        asfloat(uint4(1048867924u, 1064781113u, 0u, 0u))
    };

    v0.xyzw = input.sv_position0;
    v1.xyz = input.texcoord0;
    v2.xy = input.texcoord1;

    precise float4 fxo_shader_fxo_precise_0 = (-float4(g_hdrBufferDRRParams.x, g_hdrBufferDRRParams.y, g_hdrBufferDRRParams.z, g_hdrBufferDRRParams.w).zwzw) + float4(1.0f, 1.0f, 1.0f, 1.0f);
    r0.xyzw = asuint((fxo_shader_fxo_precise_0)).xyzw;
    r1.xyzw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyzw;
    while (true) {
        r2.x = asuint((asfloat((asint(asfloat(r1.wwww)) >= asint((asfloat(3u)).xxxx)) ? 0xffffffffu : 0u))).x;
        if (asuint((asfloat(r2.xxxx)).x) != 0u) {
            break;
        }
        precise float4 fxo_shader_fxo_precise_480 = float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx * fxo_icb_11[asuint((asfloat(r1.wwww)).x)].yyyy;
        r2.x = asuint((fxo_shader_fxo_precise_480)).x;
        precise float4 fxo_shader_fxo_precise_676 = asfloat(r2.xxxx) / float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).yyyy;
        r2.y = asuint((fxo_shader_fxo_precise_676)).y;
        r2.x = asuint((fxo_icb_11[asuint((asfloat(r1.wwww)).x)].xxxx)).x;
        precise float4 fxo_shader_fxo_precise_917 = asfloat(r2.xyxx) * float4(g_glareSize, g_objectThreshold, g_temporalSunVisibility, 0.0f).xxxx;
        r2.xy = asuint((fxo_shader_fxo_precise_917)).xy;
        r2.zw = asuint(((-asfloat(r2.xxxy)))).zw;
        r3.xyzw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyzw;
        while (true) {
            r4.x = asuint((asfloat((asint(asfloat(r3.wwww)) >= asint((asfloat(6u)).xxxx)) ? 0xffffffffu : 0u))).x;
            if (asuint((asfloat(r4.xxxx)).x) != 0u) {
                break;
            }
            r4.x = asuint((float4(asint(r3.wwww)))).x;
            precise float4 fxo_shader_fxo_precise_1492 = mad((-asfloat(r4.xxxx)), (0.16666667f).xxxx, (1.0f).xxxx);
            r4.y = asuint((fxo_shader_fxo_precise_1492)).y;
            r4.y = asuint((log2(asfloat(r4.yyyy)))).y;
            precise float4 fxo_shader_fxo_precise_1696 = asfloat(r4.yyyy) * (0.7f).xxxx;
            r4.y = asuint((fxo_shader_fxo_precise_1696)).y;
            r4.y = asuint((exp2(asfloat(r4.yyyy)))).y;
            precise float4 fxo_shader_fxo_precise_1880 = mad(asfloat(r2.xyzw), asfloat(r4.xxxx), v2.xyxy);
            r5.xyzw = asuint((fxo_shader_fxo_precise_1880)).xyzw;
            r5.xyzw = asuint((min(asfloat(r0.xyzw), asfloat(r5.xyzw)))).xyzw;
            precise float4 fxo_shader_fxo_precise_2111 = asfloat(r5.xyzw) * float4(g_hdrBufferDRRParams.x, g_hdrBufferDRRParams.y, g_hdrBufferDRRParams.z, g_hdrBufferDRRParams.w).xyxy;
            r5.xyzw = asuint((fxo_shader_fxo_precise_2111)).xyzw;
            r6.xyzw = asuint((tex2Dlod(g_hdrBufferLINEARSampler, float4(asfloat(r5.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_2470 = mad(asfloat(r4.yyyy), float4(0.5f, 0.0f, 0.2f, -0.7f), float4(0.2f, 0.0f, 0.2f, 0.9f));
            r4.xzw = asuint((fxo_shader_fxo_precise_2470)).xzw;
            precise float4 fxo_shader_fxo_precise_2658 = asfloat(r4.yyyy) * asfloat(r6.xyzx);
            r6.xyz = asuint((fxo_shader_fxo_precise_2658)).xyz;
            precise float4 fxo_shader_fxo_precise_2796 = mad(asfloat(r6.xyzx), asfloat(r4.xzwx), asfloat(r3.xyzx));
            r6.xyz = asuint((fxo_shader_fxo_precise_2796)).xyz;
            r5.xyzw = asuint((tex2Dlod(g_hdrBufferLINEARSampler, float4(asfloat(r5.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_3084 = asfloat(r4.yyyy) * asfloat(r5.xyzx);
            r5.xyz = asuint((fxo_shader_fxo_precise_3084)).xyz;
            precise float4 fxo_shader_fxo_precise_3222 = mad(asfloat(r5.xyzx), asfloat(r4.xzwx), asfloat(r6.xyzx));
            r3.xyz = asuint((fxo_shader_fxo_precise_3222)).xyz;
            r3.w = (r3.wwww + (1u).xxxx).w;
        }
        precise float4 fxo_shader_fxo_precise_3436 = mad(asfloat(r3.xyzx), float4(0.12508097f, 0.12508097f, 0.12508097f, 0.0f), asfloat(r1.xyzx));
        r1.xyz = asuint((fxo_shader_fxo_precise_3436)).xyz;
        r1.w = (r1.wwww + (1u).xxxx).w;
    }
    precise float4 fxo_shader_fxo_precise_3648 = asfloat(r1.xyzx) * float4(0.33333334f, 0.33333334f, 0.33333334f, 0.0f);
    o0.xyz = (fxo_shader_fxo_precise_3648).xyz;
    o0.w = ((1.0f).xxxx).w;
    output.sv_target0 = o0.xyzw;
    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xyz = input.texcoord0;
    v2.xy = input.texcoord1;

    r0.y = asuint(((-float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww))).y;
    r0.xz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xz;
    precise float4 fxo_shader_fxo_precise_140 = asfloat(r0.xyxx) + v2.xyxx;
    r0.xy = asuint((fxo_shader_fxo_precise_140)).xy;
    precise float4 fxo_shader_fxo_precise_249 = (-float4(g_hdrBufferDRRParams.x, g_hdrBufferDRRParams.y, g_hdrBufferDRRParams.z, g_hdrBufferDRRParams.w).zwzz) + float4(1.0f, 1.0f, 0.0f, 0.0f);
    r1.xy = asuint((fxo_shader_fxo_precise_249)).xy;
    r0.xy = asuint((min(asfloat(r0.xyxx), asfloat(r1.xyxx)))).xy;
    precise float4 fxo_shader_fxo_precise_537 = asfloat(r0.xyxx) * float4(g_hdrBufferDRRParams.x, g_hdrBufferDRRParams.y, g_hdrBufferDRRParams.z, g_hdrBufferDRRParams.w).xyxx;
    r0.xy = asuint((fxo_shader_fxo_precise_537)).xy;
    r2.xyzw = asuint((tex2Dlod(g_hdrBufferLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    r0.xy = asuint((min(asfloat(r1.xyxx), v2.xyxx))).xy;
    precise float4 fxo_shader_fxo_precise_922 = asfloat(r0.xyxx) * float4(g_hdrBufferDRRParams.x, g_hdrBufferDRRParams.y, g_hdrBufferDRRParams.z, g_hdrBufferDRRParams.w).xyxx;
    r0.xy = asuint((fxo_shader_fxo_precise_922)).xy;
    r3.xyzw = asuint((tex2Dlod(g_hdrBufferLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_1250 = asfloat(r2.xyzx) + asfloat(r3.xyzx);
    r2.xyz = asuint((fxo_shader_fxo_precise_1250)).xyz;
    r0.w = asuint((float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).wwww)).w;
    precise float4 fxo_shader_fxo_precise_1456 = asfloat(r0.zwzz) + v2.xyxx;
    r0.xy = asuint((fxo_shader_fxo_precise_1456)).xy;
    r0.xy = asuint((min(asfloat(r1.xyxx), asfloat(r0.xyxx)))).xy;
    precise float4 fxo_shader_fxo_precise_1633 = asfloat(r0.xyxx) * float4(g_hdrBufferDRRParams.x, g_hdrBufferDRRParams.y, g_hdrBufferDRRParams.z, g_hdrBufferDRRParams.w).xyxx;
    r0.xy = asuint((fxo_shader_fxo_precise_1633)).xy;
    r0.xyzw = asuint((tex2Dlod(g_hdrBufferLINEARSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_1964 = asfloat(r0.xyzx) + asfloat(r2.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_1964)).xyz;
    r2.x = asuint((float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzz)).x;
    r2.yw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).yw;
    precise float4 fxo_shader_fxo_precise_2227 = asfloat(r2.xxxy) + v2.xxxy;
    r1.zw = asuint((fxo_shader_fxo_precise_2227)).zw;
    r1.zw = asuint((min(asfloat(r1.xxxy), asfloat(r1.zzzw)))).zw;
    precise float4 fxo_shader_fxo_precise_2404 = asfloat(r1.zzzw) * float4(g_hdrBufferDRRParams.x, g_hdrBufferDRRParams.y, g_hdrBufferDRRParams.z, g_hdrBufferDRRParams.w).xxxy;
    r1.zw = asuint((fxo_shader_fxo_precise_2404)).zw;
    r3.xyzw = asuint((tex2Dlod(g_hdrBufferLINEARSampler, float4(asfloat(r1.zwzz).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_2735 = asfloat(r0.xyzx) + asfloat(r3.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_2735)).xyz;
    r2.z = asuint(((-float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzz))).z;
    precise float4 fxo_shader_fxo_precise_2944 = asfloat(r2.zzzw) + v2.xxxy;
    r1.zw = asuint((fxo_shader_fxo_precise_2944)).zw;
    r1.xy = asuint((min(asfloat(r1.xyxx), asfloat(r1.zwzz)))).xy;
    precise float4 fxo_shader_fxo_precise_3121 = asfloat(r1.xyxx) * float4(g_hdrBufferDRRParams.x, g_hdrBufferDRRParams.y, g_hdrBufferDRRParams.z, g_hdrBufferDRRParams.w).xyxx;
    r1.xy = asuint((fxo_shader_fxo_precise_3121)).xy;
    r1.xyzw = asuint((tex2Dlod(g_hdrBufferLINEARSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_3452 = asfloat(r0.xyzx) + asfloat(r1.xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_3452)).xyz;
    precise float4 fxo_shader_fxo_precise_3574 = asfloat(r0.xyzx) * float4(0.2f, 0.2f, 0.2f, 0.0f);
    r0.xyz = asuint((fxo_shader_fxo_precise_3574)).xyz;
    r0.w = asuint((dot(asfloat(r0.xyzx).xyz, float4(0.2125f, 0.7154f, 0.0721f, 0.0f).xyz).xxxx)).w;
    r1.x = asuint((max(asfloat(r0.wwww), (1e-04f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_3860 = asfloat(r0.xyzx) / asfloat(r1.xxxx);
    r0.xyz = asuint((fxo_shader_fxo_precise_3860)).xyz;
    precise float4 fxo_shader_fxo_precise_3982 = float4(g_glareSize, g_objectThreshold, g_temporalSunVisibility, 0.0f).yyyy + float4(g_glareSize, g_objectThreshold, g_temporalSunVisibility, 0.0f).yyyy;
    r1.x = asuint((fxo_shader_fxo_precise_3982)).x;
    r1.x = asuint((min(asfloat(r0.wwww), asfloat(r1.xxxx)))).x;
    precise float4 fxo_shader_fxo_precise_4280 = saturate(asfloat(r0.wwww) + (-float4(g_glareSize, g_objectThreshold, g_temporalSunVisibility, 0.0f).yyyy));
    r0.w = asuint((fxo_shader_fxo_precise_4280)).w;
    precise float4 fxo_shader_fxo_precise_4469 = asfloat(r0.wwww) * float4(g_lensFlareParams1.x, g_lensFlareParams1.y, g_lensFlareParams1.z, g_lensFlareParams1.w).wwww;
    r0.w = asuint((fxo_shader_fxo_precise_4469)).w;
    precise float4 fxo_shader_fxo_precise_4670 = asfloat(r0.xyzx) * asfloat(r1.xxxx);
    r0.xyz = asuint((fxo_shader_fxo_precise_4670)).xyz;
    precise float4 fxo_shader_fxo_precise_4792 = asfloat(r0.wwww) * asfloat(r0.xyzx);
    o0.xyz = (fxo_shader_fxo_precise_4792).xyz;
    o0.w = ((1.0f).xxxx).w;
    output.sv_target0 = o0.xyzw;
    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xyz = input.texcoord0;
    v2.xy = input.texcoord1;

    precise float4 fxo_shader_fxo_precise_0 = mad((-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx), float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w).xxxx, float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
    r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
    precise float4 fxo_shader_fxo_precise_308 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xywx;
    r1.xyz = asuint((fxo_shader_fxo_precise_308)).xyz;
    precise float4 fxo_shader_fxo_precise_507 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyxw, asfloat(r1.xyxz));
    r0.xyw = asuint((fxo_shader_fxo_precise_507)).xyw;
    precise float4 fxo_shader_fxo_precise_728 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xywx, asfloat(r0.xywx));
    r0.xyz = asuint((fxo_shader_fxo_precise_728)).xyz;
    precise float4 fxo_shader_fxo_precise_949 = asfloat(r0.xyzx) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xywx;
    r0.xyz = asuint((fxo_shader_fxo_precise_949)).xyz;
    precise float4 fxo_shader_fxo_precise_1148 = asfloat(r0.xyxx) / asfloat(r0.zzzz);
    r0.xy = asuint((fxo_shader_fxo_precise_1148)).xy;
    r0.z = asuint((float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).yyyy)).z;
    precise float4 fxo_shader_fxo_precise_1352 = asfloat(r0.zzzz) * asfloat(r0.yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_1352)).y;
    precise float4 fxo_shader_fxo_precise_1470 = asfloat(r0.yyyy) * (-0.5f).xxxx;
    r0.y = asuint((fxo_shader_fxo_precise_1470)).y;
    precise float4 fxo_shader_fxo_precise_1582 = asfloat(r0.yyyy) / float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
    r0.y = asuint((fxo_shader_fxo_precise_1582)).y;
    precise float4 fxo_shader_fxo_precise_1743 = asfloat(r0.yyyy) + (0.5f).xxxx;
    r1.y = asuint((fxo_shader_fxo_precise_1743)).y;
    precise float4 fxo_shader_fxo_precise_1855 = v2.yyyy + (-0.5f).xxxx;
    r0.y = asuint((fxo_shader_fxo_precise_1855)).y;
    precise float4 fxo_shader_fxo_precise_1958 = asfloat(r0.yyyy) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).yyyy;
    r0.y = asuint((fxo_shader_fxo_precise_1958)).y;
    precise float4 fxo_shader_fxo_precise_2119 = asfloat(r0.yyyy) / float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxx;
    r0.y = asuint((fxo_shader_fxo_precise_2119)).y;
    precise float4 fxo_shader_fxo_precise_2280 = asfloat(r0.yyyy) + (0.5f).xxxx;
    r2.y = asuint((fxo_shader_fxo_precise_2280)).y;
    r0.y = asuint(((0.5f).xxxx)).y;
    precise float4 fxo_shader_fxo_precise_2427 = mad(asfloat(r0.xxxx), asfloat(r0.yyyy), (0.5f).xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_2427)).x;
    r2.x = asuint((v2.xxxx)).x;
    precise float4 fxo_shader_fxo_precise_2593 = asfloat(r1.xyxx) + (-asfloat(r2.xyxx));
    r0.xy = asuint((fxo_shader_fxo_precise_2593)).xy;
    r0.x = asuint((dot(asfloat(r0.xyxx).xy, asfloat(r0.xyxx).xy).xxxx)).x;
    r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
    r0.x = asuint((min(asfloat(r0.xxxx), (1.0f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_2896 = mad((-asfloat(r0.xxxx)), (20.0f).xxxx, (1.0f).xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_2896)).x;
    r0.x = asuint((max(asfloat(r0.xxxx), (0.0f).xxxx))).x;
    precise float4 fxo_shader_fxo_precise_3085 = asfloat(r0.xxxx) * asfloat(r0.xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_3085)).x;
    precise float4 fxo_shader_fxo_precise_3203 = asfloat(r0.xxxx) * float4(g_glareSize, g_objectThreshold, g_temporalSunVisibility, 0.0f).zzzz;
    r0.x = asuint((fxo_shader_fxo_precise_3203)).x;
    precise float4 fxo_shader_fxo_precise_3379 = asfloat(r0.xxxx) * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_3379)).xyz;
    precise float4 fxo_shader_fxo_precise_3584 = mad(asfloat(r0.xyzx), float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy, float4(-1e-04f, -1e-04f, -1e-04f, 0.0f));
    r1.xyz = asuint((fxo_shader_fxo_precise_3584)).xyz;
    precise float4 fxo_shader_fxo_precise_3797 = asfloat(r0.xyzx) * float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy;
    r0.xyz = asuint((fxo_shader_fxo_precise_3797)).xyz;
    precise float4 fxo_shader_fxo_precise_3974 = asfloat(r0.xyzx) * float4(g_lensFlareParams1.x, g_lensFlareParams1.y, g_lensFlareParams1.z, g_lensFlareParams1.w).xxxx;
    o0.xyz = (fxo_shader_fxo_precise_3974).xyz;
    r0.xyz = asuint((asfloat((asfloat(r1.xyzx) < float4(0.0f, 0.0f, 0.0f, 0.0f)) ? 0xffffffffu : 0u))).xyz;
    r0.x = asuint((asfloat(asuint(asfloat(r0.yyyy)) | asuint(asfloat(r0.xxxx))))).x;
    r0.x = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r0.xxxx))))).x;
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        discard;
    }
    o0.w = ((1.0f).xxxx).w;
    output.sv_target0 = o0.xyzw;
    return output;
}

technique LensFlare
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_glareEnabled, g_haloEnabled, g_starBurstEnabled);
    }
}

technique LensGlare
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry3();
    }
}

technique LensThreshold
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry4();
    }
}

technique SunMask
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry5();
    }
}

