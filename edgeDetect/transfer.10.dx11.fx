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

ubuffer EdgesInstancingBuffer
{
    float4x4 g_edgesInstancingStream[16];
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
float4 g_overlayTextureSize;
float4 g_overlayTint;
float4 g_destructibleOverlayTint;
float4 g_targetSSCenter;
float4 g_edgeColor;
float4 g_selfColor;
float4 g_overlayColor1;
float4 g_overlayColor2;
float4 g_destructibleOverlayColor1;
float4 g_destructibleOverlayColor2;
float4 g_fadeColor;
float4 g_edgeColors[64];
float4 g_fillColors[64];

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
selection uint g_overlayMode < int exposedRuntime = 1; > = 0 : [0, 1, 2];
selection uint g_destructibleOverlayMode < int exposedRuntime = 1; > = 0 : [0, 1, 2];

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
Texture2D g_maskMap;
Texture2D g_finalMap;
Texture2D g_overlayTexture;
Texture2D g_destructibleOverlayTexture;

SamplerState SS_FILTER_LINEAR_ADDRESS_WRAP_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler g_destructibleOverlayTextureSampler = sampler_state
{
    Texture = g_destructibleOverlayTexture;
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

sampler g_finalMapSampler = sampler_state
{
    Texture = g_finalMap;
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

sampler g_overlayTextureSampler = sampler_state
{
    Texture = g_overlayTexture;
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
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

struct VS_INPUT_1
{
    float3 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
    uint normal0 : NORMAL0;
    float texcoord4 : TEXCOORD4;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    float4 o1 = 0;

    v0.xyzw = input.position0;
    v1.xy = input.texcoord0;

    o0.xy = (v0.xyxx).xy;
    o0.zw = (float4(0.0f, 0.0f, 0.0f, 1.0f)).zw;
    o1.xy = (v1.xyxx).xy;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform uint fxo_selection0, uniform uint fxo_selection1)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    if (fxo_selection1 == 0 || fxo_selection1 == 1) {
        if (fxo_selection0 == 2) {
            uint4 r2 = 0u;

            v0.xyzw = input.sv_position0;
            v1.xy = input.texcoord0;

            precise float4 fxo_shader_fxo_precise_0 = (-float4(g_targetSSCenter.x, g_targetSSCenter.y, g_targetSSCenter.z, g_targetSSCenter.w).xyxx) + float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx;
            r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
            precise float4 fxo_shader_fxo_precise_235 = asfloat(r0.xyxx) + v0.xyxx;
            r0.xy = asuint((fxo_shader_fxo_precise_235)).xy;
            precise float4 fxo_shader_fxo_precise_344 = asfloat(r0.xyxx) / float4(g_overlayTextureSize.x, g_overlayTextureSize.y, g_overlayTextureSize.z, g_overlayTextureSize.w).zwzz;
            r0.xy = asuint((fxo_shader_fxo_precise_344)).xy;
            precise float4 fxo_shader_fxo_precise_553 = asfloat(r0.xyxx) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r0.xy = asuint((fxo_shader_fxo_precise_553)).xy;
            r0.xyzw = asuint((tex2D(g_destructibleOverlayTextureSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_825 = asfloat(r0.yyyy) * float4(g_destructibleOverlayColor2.x, g_destructibleOverlayColor2.y, g_destructibleOverlayColor2.z, g_destructibleOverlayColor2.w).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_825)).xyzw;
            precise float4 fxo_shader_fxo_precise_1066 = mad(float4(g_destructibleOverlayColor1.x, g_destructibleOverlayColor1.y, g_destructibleOverlayColor1.z, g_destructibleOverlayColor1.w).xyzw, asfloat(r0.xxxx), asfloat(r1.xyzw));
            r0.xyzw = asuint((fxo_shader_fxo_precise_1066)).xyzw;
            precise float4 fxo_shader_fxo_precise_1331 = asfloat(r0.xyzw) * float4(g_destructibleOverlayTint.x, g_destructibleOverlayTint.y, g_destructibleOverlayTint.z, g_destructibleOverlayTint.w).xyzw;
            r0.xyzw = asuint((fxo_shader_fxo_precise_1331)).xyzw;
            r1.xy = asuint((saturate(v1.xyxx))).xy;
            precise float4 fxo_shader_fxo_precise_1610 = asfloat(r1.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r1.xy = asuint((fxo_shader_fxo_precise_1610)).xy;
            r1.xyzw = asuint((tex2Dlod(g_finalMapSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_1897 = asfloat(r1.yyyy) * float4(g_overlayColor1.x, g_overlayColor1.y, g_overlayColor1.z, g_overlayColor1.w).xyzw;
            r2.xyzw = asuint((fxo_shader_fxo_precise_1897)).xyzw;
            precise float4 fxo_shader_fxo_precise_2092 = mad(float4(g_edgeColor.x, g_edgeColor.y, g_edgeColor.z, g_edgeColor.w).xyzw, asfloat(r1.xxxx), asfloat(r2.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_2092)).xyzw;
            precise float4 fxo_shader_fxo_precise_2293 = mad(asfloat(r0.xyzw), asfloat(r1.zzzz), asfloat(r2.xyzw));
            r0.xyzw = asuint((fxo_shader_fxo_precise_2293)).xyzw;
        }
    }
    else {
        if (fxo_selection0 == 2) {
            uint4 r2 = 0u;

            v0.xyzw = input.sv_position0;
            v1.xy = input.texcoord0;

            precise float4 fxo_shader_fxo_precise_0 = (-float4(g_targetSSCenter.x, g_targetSSCenter.y, g_targetSSCenter.z, g_targetSSCenter.w).xyxy) + float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxy;
            r0.xyzw = asuint((fxo_shader_fxo_precise_0)).xyzw;
            precise float4 fxo_shader_fxo_precise_239 = asfloat(r0.xyzw) + v0.xyxy;
            r0.xyzw = asuint((fxo_shader_fxo_precise_239)).xyzw;
            precise float4 fxo_shader_fxo_precise_352 = asfloat(r0.xyzw) / float4(g_overlayTextureSize.x, g_overlayTextureSize.y, g_overlayTextureSize.z, g_overlayTextureSize.w).xyzw;
            r0.xyzw = asuint((fxo_shader_fxo_precise_352)).xyzw;
            precise float4 fxo_shader_fxo_precise_565 = asfloat(r0.xyzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
            r0.xyzw = asuint((fxo_shader_fxo_precise_565)).xyzw;
            r1.xyzw = asuint((g_destructibleOverlayTexture.Sample(SS_FILTER_LINEAR_ADDRESS_WRAP_shared, asfloat(r0.zwzz).xy).xyzw)).xyzw;
            r0.xyzw = asuint((g_overlayTexture.Sample(SS_FILTER_LINEAR_ADDRESS_WRAP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_990 = asfloat(r1.yyyy) * float4(g_destructibleOverlayColor2.x, g_destructibleOverlayColor2.y, g_destructibleOverlayColor2.z, g_destructibleOverlayColor2.w).xyzw;
            r2.xyzw = asuint((fxo_shader_fxo_precise_990)).xyzw;
            precise float4 fxo_shader_fxo_precise_1231 = mad(float4(g_destructibleOverlayColor1.x, g_destructibleOverlayColor1.y, g_destructibleOverlayColor1.z, g_destructibleOverlayColor1.w).xyzw, asfloat(r1.xxxx), asfloat(r2.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_1231)).xyzw;
            precise float4 fxo_shader_fxo_precise_1496 = asfloat(r1.xyzw) * float4(g_destructibleOverlayTint.x, g_destructibleOverlayTint.y, g_destructibleOverlayTint.z, g_destructibleOverlayTint.w).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_1496)).xyzw;
            precise float4 fxo_shader_fxo_precise_1731 = asfloat(r0.yyyy) * float4(g_overlayColor2.x, g_overlayColor2.y, g_overlayColor2.z, g_overlayColor2.w).xyzw;
            r2.xyzw = asuint((fxo_shader_fxo_precise_1731)).xyzw;
            precise float4 fxo_shader_fxo_precise_1926 = mad(float4(g_overlayColor1.x, g_overlayColor1.y, g_overlayColor1.z, g_overlayColor1.w).xyzw, asfloat(r0.xxxx), asfloat(r2.xyzw));
            r0.xyzw = asuint((fxo_shader_fxo_precise_1926)).xyzw;
            precise float4 fxo_shader_fxo_precise_2143 = asfloat(r0.xyzw) * float4(g_overlayTint.x, g_overlayTint.y, g_overlayTint.z, g_overlayTint.w).xyzw;
            r0.xyzw = asuint((fxo_shader_fxo_precise_2143)).xyzw;
            r2.xy = asuint((saturate(v1.xyxx))).xy;
            precise float4 fxo_shader_fxo_precise_2374 = asfloat(r2.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r2.xy = asuint((fxo_shader_fxo_precise_2374)).xy;
            r2.xyzw = asuint((tex2Dlod(g_finalMapSampler, float4(asfloat(r2.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_2661 = asfloat(r0.xyzw) * asfloat(r2.yyyy);
            r0.xyzw = asuint((fxo_shader_fxo_precise_2661)).xyzw;
            precise float4 fxo_shader_fxo_precise_2785 = mad(float4(g_edgeColor.x, g_edgeColor.y, g_edgeColor.z, g_edgeColor.w).xyzw, asfloat(r2.xxxx), asfloat(r0.xyzw));
            r0.xyzw = asuint((fxo_shader_fxo_precise_2785)).xyzw;
            precise float4 fxo_shader_fxo_precise_2986 = mad(asfloat(r1.xyzw), asfloat(r2.zzzz), asfloat(r0.xyzw));
            r0.xyzw = asuint((fxo_shader_fxo_precise_2986)).xyzw;
            precise float4 fxo_shader_fxo_precise_3132 = asfloat(r2.wwww) * float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_3132)).xyzw;
        }
    }
    if (fxo_selection1 == 0) {
        if (fxo_selection0 == 0) {

            v0.xyzw = input.sv_position0;
            v1.xy = input.texcoord0;

            r0.xy = asuint((saturate(v1.xyxx))).xy;
            precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r0.xy = asuint((fxo_shader_fxo_precise_44)).xy;
            r0.xyzw = asuint((tex2Dlod(g_finalMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_327 = asfloat(r0.xxxx) * float4(g_edgeColor.x, g_edgeColor.y, g_edgeColor.z, g_edgeColor.w).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_327)).xyzw;
            precise float4 fxo_shader_fxo_precise_504 = asfloat(r0.wwww) * float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw;
            r0.xyzw = asuint((fxo_shader_fxo_precise_504)).xyzw;
            precise float4 fxo_shader_fxo_precise_681 = mad(float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw, asfloat(r1.xyzw), asfloat(r0.xyzw));
            o0.xyzw = (fxo_shader_fxo_precise_681).xyzw;
        }
        else if (fxo_selection0 == 1) {

            v0.xyzw = input.sv_position0;
            v1.xy = input.texcoord0;

            r0.xy = asuint((saturate(v1.xyxx))).xy;
            precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r0.xy = asuint((fxo_shader_fxo_precise_44)).xy;
            r0.xyzw = asuint((tex2Dlod(g_finalMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_327 = asfloat(r0.yyyy) * float4(g_overlayColor1.x, g_overlayColor1.y, g_overlayColor1.z, g_overlayColor1.w).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_327)).xyzw;
            precise float4 fxo_shader_fxo_precise_520 = mad(float4(g_edgeColor.x, g_edgeColor.y, g_edgeColor.z, g_edgeColor.w).xyzw, asfloat(r0.xxxx), asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_520)).xyzw;
            precise float4 fxo_shader_fxo_precise_719 = mad(float4(g_destructibleOverlayColor1.x, g_destructibleOverlayColor1.y, g_destructibleOverlayColor1.z, g_destructibleOverlayColor1.w).xyzw, asfloat(r0.zzzz), asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_719)).xyzw;
            precise float4 fxo_shader_fxo_precise_982 = asfloat(r0.wwww) * float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw;
            r0.xyzw = asuint((fxo_shader_fxo_precise_982)).xyzw;
            precise float4 fxo_shader_fxo_precise_1159 = mad(float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw, asfloat(r1.xyzw), asfloat(r0.xyzw));
            o0.xyzw = (fxo_shader_fxo_precise_1159).xyzw;
        }
        else {
            precise float4 fxo_shader_fxo_precise_2439 = asfloat(r1.wwww) * float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_2439)).xyzw;
            precise float4 fxo_shader_fxo_precise_2618 = mad(float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw, asfloat(r0.xyzw), asfloat(r1.xyzw));
            o0.xyzw = (fxo_shader_fxo_precise_2618).xyzw;
        }
    }
    else if (fxo_selection1 == 1) {
        if (fxo_selection0 == 0 || fxo_selection0 == 1) {

            v0.xyzw = input.sv_position0;
            v1.xy = input.texcoord0;

            r0.xy = asuint((saturate(v1.xyxx))).xy;
            precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r0.xy = asuint((fxo_shader_fxo_precise_44)).xy;
            r0.xyzw = asuint((tex2Dlod(g_finalMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_327 = asfloat(r0.yyyy) * float4(g_overlayColor1.x, g_overlayColor1.y, g_overlayColor1.z, g_overlayColor1.w).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_327)).xyzw;
            precise float4 fxo_shader_fxo_precise_520 = mad(float4(g_edgeColor.x, g_edgeColor.y, g_edgeColor.z, g_edgeColor.w).xyzw, asfloat(r0.xxxx), asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_520)).xyzw;
            precise float4 fxo_shader_fxo_precise_719 = mad(float4(g_destructibleOverlayColor1.x, g_destructibleOverlayColor1.y, g_destructibleOverlayColor1.z, g_destructibleOverlayColor1.w).xyzw, asfloat(r0.zzzz), asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_719)).xyzw;
            precise float4 fxo_shader_fxo_precise_982 = asfloat(r0.wwww) * float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw;
            r0.xyzw = asuint((fxo_shader_fxo_precise_982)).xyzw;
            precise float4 fxo_shader_fxo_precise_1159 = mad(float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw, asfloat(r1.xyzw), asfloat(r0.xyzw));
            o0.xyzw = (fxo_shader_fxo_precise_1159).xyzw;
        }
        else {
            precise float4 fxo_shader_fxo_precise_2439 = asfloat(r1.wwww) * float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_2439)).xyzw;
            precise float4 fxo_shader_fxo_precise_2618 = mad(float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw, asfloat(r0.xyzw), asfloat(r1.xyzw));
            o0.xyzw = (fxo_shader_fxo_precise_2618).xyzw;
        }
    }
    else {
        if (fxo_selection0 == 0 || fxo_selection0 == 1) {

            v0.xyzw = input.sv_position0;
            v1.xy = input.texcoord0;

            precise float4 fxo_shader_fxo_precise_0 = (-float4(g_targetSSCenter.x, g_targetSSCenter.y, g_targetSSCenter.z, g_targetSSCenter.w).xyxx) + float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx;
            r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
            precise float4 fxo_shader_fxo_precise_235 = asfloat(r0.xyxx) + v0.xyxx;
            r0.xy = asuint((fxo_shader_fxo_precise_235)).xy;
            precise float4 fxo_shader_fxo_precise_344 = asfloat(r0.xyxx) / float4(g_overlayTextureSize.x, g_overlayTextureSize.y, g_overlayTextureSize.z, g_overlayTextureSize.w).xyxx;
            r0.xy = asuint((fxo_shader_fxo_precise_344)).xy;
            precise float4 fxo_shader_fxo_precise_553 = asfloat(r0.xyxx) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r0.xy = asuint((fxo_shader_fxo_precise_553)).xy;
            r0.xyzw = asuint((tex2D(g_overlayTextureSampler, asfloat(r0.xyxx).xy).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_813 = asfloat(r0.yyyy) * float4(g_overlayColor2.x, g_overlayColor2.y, g_overlayColor2.z, g_overlayColor2.w).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_813)).xyzw;
            precise float4 fxo_shader_fxo_precise_1006 = mad(float4(g_overlayColor1.x, g_overlayColor1.y, g_overlayColor1.z, g_overlayColor1.w).xyzw, asfloat(r0.xxxx), asfloat(r1.xyzw));
            r0.xyzw = asuint((fxo_shader_fxo_precise_1006)).xyzw;
            precise float4 fxo_shader_fxo_precise_1223 = asfloat(r0.xyzw) * float4(g_overlayTint.x, g_overlayTint.y, g_overlayTint.z, g_overlayTint.w).xyzw;
            r0.xyzw = asuint((fxo_shader_fxo_precise_1223)).xyzw;
            r1.xy = asuint((saturate(v1.xyxx))).xy;
            precise float4 fxo_shader_fxo_precise_1454 = asfloat(r1.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r1.xy = asuint((fxo_shader_fxo_precise_1454)).xy;
            r1.xyzw = asuint((tex2Dlod(g_finalMapSampler, float4(asfloat(r1.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_1741 = asfloat(r0.xyzw) * asfloat(r1.yyyy);
            r0.xyzw = asuint((fxo_shader_fxo_precise_1741)).xyzw;
            precise float4 fxo_shader_fxo_precise_1865 = mad(float4(g_edgeColor.x, g_edgeColor.y, g_edgeColor.z, g_edgeColor.w).xyzw, asfloat(r1.xxxx), asfloat(r0.xyzw));
            r0.xyzw = asuint((fxo_shader_fxo_precise_1865)).xyzw;
            precise float4 fxo_shader_fxo_precise_2066 = mad(float4(g_destructibleOverlayColor1.x, g_destructibleOverlayColor1.y, g_destructibleOverlayColor1.z, g_destructibleOverlayColor1.w).xyzw, asfloat(r1.zzzz), asfloat(r0.xyzw));
            r0.xyzw = asuint((fxo_shader_fxo_precise_2066)).xyzw;
            precise float4 fxo_shader_fxo_precise_2331 = asfloat(r1.wwww) * float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_2331)).xyzw;
            precise float4 fxo_shader_fxo_precise_2510 = mad(float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw, asfloat(r0.xyzw), asfloat(r1.xyzw));
            o0.xyzw = (fxo_shader_fxo_precise_2510).xyzw;
        }
        else {
            precise float4 fxo_shader_fxo_precise_3311 = mad(float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw, asfloat(r0.xyzw), asfloat(r1.xyzw));
            o0.xyzw = (fxo_shader_fxo_precise_3311).xyzw;
        }
    }
    output.sv_target0 = o0.xyzw;
    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;

    r0.xy = asuint((saturate(v1.xyxx))).xy;
    precise float4 fxo_shader_fxo_precise_44 = asfloat(r0.xyxx) * float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
    r0.xy = asuint((fxo_shader_fxo_precise_44)).xy;
    o0.xyzw = (tex2Dlod(g_finalMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw).xyzw;
    output.sv_target0 = o0.xyzw;
    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input, uniform uint fxo_selection0, uniform uint fxo_selection1)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;

    r0.xy = asuint((asfloat(int4(v0.xyxx)))).xy;
    r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r0.xyzw = asuint((g_maskMap.Load(asint(asfloat(r0.xyzw)).xyz).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_181 = mad(asfloat(r0.xxxx), (255.0f).xxxx, (0.5f).xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_181)).x;
    r0.x = asuint((asfloat(uint4(asfloat(r0.xxxx))))).x;
    r0.xyzw = (r0.xxxx & uint4(64u, 64u, 128u, 128u)).xyzw;
    r0.xyzw = asuint((asuint(asfloat(r0.xyzw)) != 0u ? float4(1.0f, 0.0f, 0.0f, 1.0f) : float4(0.0f, 0.0f, 0.0f, 0.0f))).xyzw;
    precise float4 fxo_shader_fxo_precise_547 = asfloat(r0.zwzw) + asfloat(r0.xyyx);
    o0.xyzw = (fxo_shader_fxo_precise_547).xyzw;
    output.sv_target0 = o0.xyzw;
    return output;
}

VS_OUTPUT_1 fxo_entry4(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    float4 fxo_shader_fxo_cb_1[64];
    fxo_shader_fxo_cb_1[0] = float4(g_edgesInstancingStream[0][0][0], g_edgesInstancingStream[0][0][1], g_edgesInstancingStream[0][0][2], g_edgesInstancingStream[0][0][3]);
    fxo_shader_fxo_cb_1[1] = float4(g_edgesInstancingStream[0][1][0], g_edgesInstancingStream[0][1][1], g_edgesInstancingStream[0][1][2], g_edgesInstancingStream[0][1][3]);
    fxo_shader_fxo_cb_1[2] = float4(g_edgesInstancingStream[0][2][0], g_edgesInstancingStream[0][2][1], g_edgesInstancingStream[0][2][2], g_edgesInstancingStream[0][2][3]);
    fxo_shader_fxo_cb_1[3] = float4(g_edgesInstancingStream[0][3][0], g_edgesInstancingStream[0][3][1], g_edgesInstancingStream[0][3][2], g_edgesInstancingStream[0][3][3]);
    fxo_shader_fxo_cb_1[4] = float4(g_edgesInstancingStream[1][0][0], g_edgesInstancingStream[1][0][1], g_edgesInstancingStream[1][0][2], g_edgesInstancingStream[1][0][3]);
    fxo_shader_fxo_cb_1[5] = float4(g_edgesInstancingStream[1][1][0], g_edgesInstancingStream[1][1][1], g_edgesInstancingStream[1][1][2], g_edgesInstancingStream[1][1][3]);
    fxo_shader_fxo_cb_1[6] = float4(g_edgesInstancingStream[1][2][0], g_edgesInstancingStream[1][2][1], g_edgesInstancingStream[1][2][2], g_edgesInstancingStream[1][2][3]);
    fxo_shader_fxo_cb_1[7] = float4(g_edgesInstancingStream[1][3][0], g_edgesInstancingStream[1][3][1], g_edgesInstancingStream[1][3][2], g_edgesInstancingStream[1][3][3]);
    fxo_shader_fxo_cb_1[8] = float4(g_edgesInstancingStream[2][0][0], g_edgesInstancingStream[2][0][1], g_edgesInstancingStream[2][0][2], g_edgesInstancingStream[2][0][3]);
    fxo_shader_fxo_cb_1[9] = float4(g_edgesInstancingStream[2][1][0], g_edgesInstancingStream[2][1][1], g_edgesInstancingStream[2][1][2], g_edgesInstancingStream[2][1][3]);
    fxo_shader_fxo_cb_1[10] = float4(g_edgesInstancingStream[2][2][0], g_edgesInstancingStream[2][2][1], g_edgesInstancingStream[2][2][2], g_edgesInstancingStream[2][2][3]);
    fxo_shader_fxo_cb_1[11] = float4(g_edgesInstancingStream[2][3][0], g_edgesInstancingStream[2][3][1], g_edgesInstancingStream[2][3][2], g_edgesInstancingStream[2][3][3]);
    fxo_shader_fxo_cb_1[12] = float4(g_edgesInstancingStream[3][0][0], g_edgesInstancingStream[3][0][1], g_edgesInstancingStream[3][0][2], g_edgesInstancingStream[3][0][3]);
    fxo_shader_fxo_cb_1[13] = float4(g_edgesInstancingStream[3][1][0], g_edgesInstancingStream[3][1][1], g_edgesInstancingStream[3][1][2], g_edgesInstancingStream[3][1][3]);
    fxo_shader_fxo_cb_1[14] = float4(g_edgesInstancingStream[3][2][0], g_edgesInstancingStream[3][2][1], g_edgesInstancingStream[3][2][2], g_edgesInstancingStream[3][2][3]);
    fxo_shader_fxo_cb_1[15] = float4(g_edgesInstancingStream[3][3][0], g_edgesInstancingStream[3][3][1], g_edgesInstancingStream[3][3][2], g_edgesInstancingStream[3][3][3]);
    fxo_shader_fxo_cb_1[16] = float4(g_edgesInstancingStream[4][0][0], g_edgesInstancingStream[4][0][1], g_edgesInstancingStream[4][0][2], g_edgesInstancingStream[4][0][3]);
    fxo_shader_fxo_cb_1[17] = float4(g_edgesInstancingStream[4][1][0], g_edgesInstancingStream[4][1][1], g_edgesInstancingStream[4][1][2], g_edgesInstancingStream[4][1][3]);
    fxo_shader_fxo_cb_1[18] = float4(g_edgesInstancingStream[4][2][0], g_edgesInstancingStream[4][2][1], g_edgesInstancingStream[4][2][2], g_edgesInstancingStream[4][2][3]);
    fxo_shader_fxo_cb_1[19] = float4(g_edgesInstancingStream[4][3][0], g_edgesInstancingStream[4][3][1], g_edgesInstancingStream[4][3][2], g_edgesInstancingStream[4][3][3]);
    fxo_shader_fxo_cb_1[20] = float4(g_edgesInstancingStream[5][0][0], g_edgesInstancingStream[5][0][1], g_edgesInstancingStream[5][0][2], g_edgesInstancingStream[5][0][3]);
    fxo_shader_fxo_cb_1[21] = float4(g_edgesInstancingStream[5][1][0], g_edgesInstancingStream[5][1][1], g_edgesInstancingStream[5][1][2], g_edgesInstancingStream[5][1][3]);
    fxo_shader_fxo_cb_1[22] = float4(g_edgesInstancingStream[5][2][0], g_edgesInstancingStream[5][2][1], g_edgesInstancingStream[5][2][2], g_edgesInstancingStream[5][2][3]);
    fxo_shader_fxo_cb_1[23] = float4(g_edgesInstancingStream[5][3][0], g_edgesInstancingStream[5][3][1], g_edgesInstancingStream[5][3][2], g_edgesInstancingStream[5][3][3]);
    fxo_shader_fxo_cb_1[24] = float4(g_edgesInstancingStream[6][0][0], g_edgesInstancingStream[6][0][1], g_edgesInstancingStream[6][0][2], g_edgesInstancingStream[6][0][3]);
    fxo_shader_fxo_cb_1[25] = float4(g_edgesInstancingStream[6][1][0], g_edgesInstancingStream[6][1][1], g_edgesInstancingStream[6][1][2], g_edgesInstancingStream[6][1][3]);
    fxo_shader_fxo_cb_1[26] = float4(g_edgesInstancingStream[6][2][0], g_edgesInstancingStream[6][2][1], g_edgesInstancingStream[6][2][2], g_edgesInstancingStream[6][2][3]);
    fxo_shader_fxo_cb_1[27] = float4(g_edgesInstancingStream[6][3][0], g_edgesInstancingStream[6][3][1], g_edgesInstancingStream[6][3][2], g_edgesInstancingStream[6][3][3]);
    fxo_shader_fxo_cb_1[28] = float4(g_edgesInstancingStream[7][0][0], g_edgesInstancingStream[7][0][1], g_edgesInstancingStream[7][0][2], g_edgesInstancingStream[7][0][3]);
    fxo_shader_fxo_cb_1[29] = float4(g_edgesInstancingStream[7][1][0], g_edgesInstancingStream[7][1][1], g_edgesInstancingStream[7][1][2], g_edgesInstancingStream[7][1][3]);
    fxo_shader_fxo_cb_1[30] = float4(g_edgesInstancingStream[7][2][0], g_edgesInstancingStream[7][2][1], g_edgesInstancingStream[7][2][2], g_edgesInstancingStream[7][2][3]);
    fxo_shader_fxo_cb_1[31] = float4(g_edgesInstancingStream[7][3][0], g_edgesInstancingStream[7][3][1], g_edgesInstancingStream[7][3][2], g_edgesInstancingStream[7][3][3]);
    fxo_shader_fxo_cb_1[32] = float4(g_edgesInstancingStream[8][0][0], g_edgesInstancingStream[8][0][1], g_edgesInstancingStream[8][0][2], g_edgesInstancingStream[8][0][3]);
    fxo_shader_fxo_cb_1[33] = float4(g_edgesInstancingStream[8][1][0], g_edgesInstancingStream[8][1][1], g_edgesInstancingStream[8][1][2], g_edgesInstancingStream[8][1][3]);
    fxo_shader_fxo_cb_1[34] = float4(g_edgesInstancingStream[8][2][0], g_edgesInstancingStream[8][2][1], g_edgesInstancingStream[8][2][2], g_edgesInstancingStream[8][2][3]);
    fxo_shader_fxo_cb_1[35] = float4(g_edgesInstancingStream[8][3][0], g_edgesInstancingStream[8][3][1], g_edgesInstancingStream[8][3][2], g_edgesInstancingStream[8][3][3]);
    fxo_shader_fxo_cb_1[36] = float4(g_edgesInstancingStream[9][0][0], g_edgesInstancingStream[9][0][1], g_edgesInstancingStream[9][0][2], g_edgesInstancingStream[9][0][3]);
    fxo_shader_fxo_cb_1[37] = float4(g_edgesInstancingStream[9][1][0], g_edgesInstancingStream[9][1][1], g_edgesInstancingStream[9][1][2], g_edgesInstancingStream[9][1][3]);
    fxo_shader_fxo_cb_1[38] = float4(g_edgesInstancingStream[9][2][0], g_edgesInstancingStream[9][2][1], g_edgesInstancingStream[9][2][2], g_edgesInstancingStream[9][2][3]);
    fxo_shader_fxo_cb_1[39] = float4(g_edgesInstancingStream[9][3][0], g_edgesInstancingStream[9][3][1], g_edgesInstancingStream[9][3][2], g_edgesInstancingStream[9][3][3]);
    fxo_shader_fxo_cb_1[40] = float4(g_edgesInstancingStream[10][0][0], g_edgesInstancingStream[10][0][1], g_edgesInstancingStream[10][0][2], g_edgesInstancingStream[10][0][3]);
    fxo_shader_fxo_cb_1[41] = float4(g_edgesInstancingStream[10][1][0], g_edgesInstancingStream[10][1][1], g_edgesInstancingStream[10][1][2], g_edgesInstancingStream[10][1][3]);
    fxo_shader_fxo_cb_1[42] = float4(g_edgesInstancingStream[10][2][0], g_edgesInstancingStream[10][2][1], g_edgesInstancingStream[10][2][2], g_edgesInstancingStream[10][2][3]);
    fxo_shader_fxo_cb_1[43] = float4(g_edgesInstancingStream[10][3][0], g_edgesInstancingStream[10][3][1], g_edgesInstancingStream[10][3][2], g_edgesInstancingStream[10][3][3]);
    fxo_shader_fxo_cb_1[44] = float4(g_edgesInstancingStream[11][0][0], g_edgesInstancingStream[11][0][1], g_edgesInstancingStream[11][0][2], g_edgesInstancingStream[11][0][3]);
    fxo_shader_fxo_cb_1[45] = float4(g_edgesInstancingStream[11][1][0], g_edgesInstancingStream[11][1][1], g_edgesInstancingStream[11][1][2], g_edgesInstancingStream[11][1][3]);
    fxo_shader_fxo_cb_1[46] = float4(g_edgesInstancingStream[11][2][0], g_edgesInstancingStream[11][2][1], g_edgesInstancingStream[11][2][2], g_edgesInstancingStream[11][2][3]);
    fxo_shader_fxo_cb_1[47] = float4(g_edgesInstancingStream[11][3][0], g_edgesInstancingStream[11][3][1], g_edgesInstancingStream[11][3][2], g_edgesInstancingStream[11][3][3]);
    fxo_shader_fxo_cb_1[48] = float4(g_edgesInstancingStream[12][0][0], g_edgesInstancingStream[12][0][1], g_edgesInstancingStream[12][0][2], g_edgesInstancingStream[12][0][3]);
    fxo_shader_fxo_cb_1[49] = float4(g_edgesInstancingStream[12][1][0], g_edgesInstancingStream[12][1][1], g_edgesInstancingStream[12][1][2], g_edgesInstancingStream[12][1][3]);
    fxo_shader_fxo_cb_1[50] = float4(g_edgesInstancingStream[12][2][0], g_edgesInstancingStream[12][2][1], g_edgesInstancingStream[12][2][2], g_edgesInstancingStream[12][2][3]);
    fxo_shader_fxo_cb_1[51] = float4(g_edgesInstancingStream[12][3][0], g_edgesInstancingStream[12][3][1], g_edgesInstancingStream[12][3][2], g_edgesInstancingStream[12][3][3]);
    fxo_shader_fxo_cb_1[52] = float4(g_edgesInstancingStream[13][0][0], g_edgesInstancingStream[13][0][1], g_edgesInstancingStream[13][0][2], g_edgesInstancingStream[13][0][3]);
    fxo_shader_fxo_cb_1[53] = float4(g_edgesInstancingStream[13][1][0], g_edgesInstancingStream[13][1][1], g_edgesInstancingStream[13][1][2], g_edgesInstancingStream[13][1][3]);
    fxo_shader_fxo_cb_1[54] = float4(g_edgesInstancingStream[13][2][0], g_edgesInstancingStream[13][2][1], g_edgesInstancingStream[13][2][2], g_edgesInstancingStream[13][2][3]);
    fxo_shader_fxo_cb_1[55] = float4(g_edgesInstancingStream[13][3][0], g_edgesInstancingStream[13][3][1], g_edgesInstancingStream[13][3][2], g_edgesInstancingStream[13][3][3]);
    fxo_shader_fxo_cb_1[56] = float4(g_edgesInstancingStream[14][0][0], g_edgesInstancingStream[14][0][1], g_edgesInstancingStream[14][0][2], g_edgesInstancingStream[14][0][3]);
    fxo_shader_fxo_cb_1[57] = float4(g_edgesInstancingStream[14][1][0], g_edgesInstancingStream[14][1][1], g_edgesInstancingStream[14][1][2], g_edgesInstancingStream[14][1][3]);
    fxo_shader_fxo_cb_1[58] = float4(g_edgesInstancingStream[14][2][0], g_edgesInstancingStream[14][2][1], g_edgesInstancingStream[14][2][2], g_edgesInstancingStream[14][2][3]);
    fxo_shader_fxo_cb_1[59] = float4(g_edgesInstancingStream[14][3][0], g_edgesInstancingStream[14][3][1], g_edgesInstancingStream[14][3][2], g_edgesInstancingStream[14][3][3]);
    fxo_shader_fxo_cb_1[60] = float4(g_edgesInstancingStream[15][0][0], g_edgesInstancingStream[15][0][1], g_edgesInstancingStream[15][0][2], g_edgesInstancingStream[15][0][3]);
    fxo_shader_fxo_cb_1[61] = float4(g_edgesInstancingStream[15][1][0], g_edgesInstancingStream[15][1][1], g_edgesInstancingStream[15][1][2], g_edgesInstancingStream[15][1][3]);
    fxo_shader_fxo_cb_1[62] = float4(g_edgesInstancingStream[15][2][0], g_edgesInstancingStream[15][2][1], g_edgesInstancingStream[15][2][2], g_edgesInstancingStream[15][2][3]);
    fxo_shader_fxo_cb_1[63] = float4(g_edgesInstancingStream[15][3][0], g_edgesInstancingStream[15][3][1], g_edgesInstancingStream[15][3][2], g_edgesInstancingStream[15][3][3]);

    v0.xyz = input.position0;
    v1.xy = input.texcoord0;
    v2.x = asfloat(input.normal0);
    v3.x = input.texcoord4;

    r0.x = asuint((asfloat(uint4(v3.xxxx)))).x;
    r0.x = (r0.xxxx << ((2u).xxxx & 31u)).x;
    precise float4 fxo_shader_fxo_precise_93 = v0.yyyy * fxo_shader_fxo_cb_1[(1 + asuint((asfloat(r0.xxxx)).x))].xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_93)).xyzw;
    precise float4 fxo_shader_fxo_precise_238 = mad(v0.xxxx, fxo_shader_fxo_cb_1[asuint((asfloat(r0.xxxx)).x)].xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_238)).xyzw;
    precise float4 fxo_shader_fxo_precise_401 = mad(v0.zzzz, fxo_shader_fxo_cb_1[(2 + asuint((asfloat(r0.xxxx)).x))].xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_401)).xyzw;
    precise float4 fxo_shader_fxo_precise_570 = asfloat(r1.xyzw) + fxo_shader_fxo_cb_1[(3 + asuint((asfloat(r0.xxxx)).x))].xyzw;
    r0.xyzw = asuint((fxo_shader_fxo_precise_570)).xyzw;
    precise float4 fxo_shader_fxo_precise_726 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xyzw;
    r1.xyzw = asuint((fxo_shader_fxo_precise_726)).xyzw;
    precise float4 fxo_shader_fxo_precise_959 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_959)).xyzw;
    precise float4 fxo_shader_fxo_precise_1214 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
    r1.xyzw = asuint((fxo_shader_fxo_precise_1214)).xyzw;
    precise float4 fxo_shader_fxo_precise_1471 = mad(asfloat(r0.wwww), float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xyzw, asfloat(r1.xyzw));
    o0.xyzw = (fxo_shader_fxo_precise_1471).xyzw;
    output.sv_position0 = o0.xyzw;
    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT_1 input, uniform uint fxo_selection0, uniform uint fxo_selection1)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    if (fxo_selection1 == 0) {
        if (fxo_selection0 == 1 || fxo_selection0 == 2) {
            uint4 r5 = 0u;

            v0.xyzw = input.sv_position0;

            precise float4 fxo_shader_fxo_precise_0 = (-float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).zwzz) + float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
            r0.xy = asuint((min(asfloat(r0.xyxx), float4(1.0f, 1.0f, 0.0f, 0.0f)))).xy;
            precise float4 fxo_shader_fxo_precise_303 = mad(asfloat(r0.xyxx), float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx, float4(-1.0f, -1.0f, 0.0f, 0.0f));
            r0.xy = asuint((fxo_shader_fxo_precise_303)).xy;
            r0.xy = asuint((asfloat(uint4(asfloat(r0.xyxx))))).xy;
            r0.xy = asuint((float4(r0.xyxx))).xy;
            r0.zw = asuint((trunc(v0.xxxy))).zw;
            precise float4 fxo_shader_fxo_precise_638 = asfloat(r0.zwzw) + float4(-2.0f, 0.0f, 2.0f, 0.0f);
            r1.xyzw = asuint((fxo_shader_fxo_precise_638)).xyzw;
            r1.zw = asuint((min(asfloat(r0.xxxw), asfloat(r1.zzzw)))).zw;
            r2.xy = asuint((asfloat(int4(abs(asfloat(r1.xyxx)))))).xy;
            r1.xy = asuint((asfloat(int4(asfloat(r1.zwzz))))).xy;
            r1.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r1.xyzw = asuint((g_maskMap.Load(asint(asfloat(r1.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_1095 = mad(asfloat(r1.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_1095)).x;
            r0.x = asuint((asfloat(uint4(asfloat(r0.xxxx))))).x;
            r1.x = (r0.xxxx & (63u).xxxx).x;
            r2.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r2.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_1455 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r1.y = asuint((fxo_shader_fxo_precise_1455)).y;
            r1.y = asuint((asfloat(uint4(asfloat(r1.yyyy))))).y;
            r1.z = (r1.yyyy & (63u).xxxx).z;
            r0.x = asuint((asfloat(asuint(asfloat(r0.xxxx)) | asuint(asfloat(r1.yyyy))))).x;
            r0.x = (r0.xxxx & (63u).xxxx).x;
            r1.y = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.zzzz))).y;
            r1.y = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.yyyy))).y;
            precise float4 fxo_shader_fxo_precise_1987 = asfloat(r0.zwzw) + float4(0.0f, -2.0f, 0.0f, 2.0f);
            r2.xyzw = asuint((fxo_shader_fxo_precise_1987)).xyzw;
            r0.yz = asuint((min(asfloat(r0.zzyz), asfloat(r2.zzwz)))).yz;
            r2.xy = asuint((asfloat(int4(abs(asfloat(r2.xyxx)))))).xy;
            r3.xy = asuint((asfloat(int4(asfloat(r0.yzyy))))).xy;
            r2.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r2.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_2448 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_2448)).y;
            r0.y = asuint((asfloat(uint4(asfloat(r0.yyyy))))).y;
            r0.z = (r0.yyyy & (63u).xxxx).z;
            r0.w = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.zzzz) : asfloat(r1.yyyy))).w;
            r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r3.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_2901 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_2901)).w;
            r1.w = asuint((asfloat(uint4(asfloat(r1.wwww))))).w;
            r2.x = (r1.wwww & (63u).xxxx).x;
            r0.y = asuint((asfloat(asuint(asfloat(r0.yyyy)) | asuint(asfloat(r1.wwww))))).y;
            r0.y = (r0.yyyy & (63u).xxxx).y;
            r0.xy = asuint((asfloat((asint(asfloat(r0.xyxx)) != asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
            r0.w = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.xxxx) : asfloat(r0.wwww))).w;
            r0.w = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).w;
            r1.w = asuint((asfloat((asint(asfloat(r0.zzzz)) != asint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
            r0.z = asuint((asfloat((asint(asfloat(r0.zzzz)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).z;
            r2.x = asuint((asfloat((asint(asfloat(r2.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).x;
            r0.w = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r0.wwww) : asfloat(r1.yyyy))).w;
            r0.y = (r0.yyyy & r1.wwww).y;
            r0.y = (r0.wwww & r0.yyyy).y;
            r0.w = asuint((asfloat((asint(asfloat(r1.xxxx)) != asint(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).w;
            r1.xz = asuint((asfloat((asint(asfloat(r1.xxzx)) == asint(float4(asfloat(1u), 0.0f, asfloat(1u), 0.0f))) ? 0xffffffffu : 0u))).xz;
            r1.x = asuint((asfloat(asuint(asfloat(r1.xxxx)) | asuint(asfloat(r1.zzzz))))).x;
            r0.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r1.xxxx))))).z;
            r0.z = asuint((asfloat(asuint(asfloat(r2.xxxx)) | asuint(asfloat(r0.zzzz))))).z;
            r0.x = (r0.xxxx & r0.wwww).x;
            r0.x = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r1.yyyy) : asfloat(r0.yyyy))).x;
            r0.y = asuint((asfloat((asint(asfloat(r0.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).y;
            r1.xyz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? float4(0.0f, 0.0f, 1.0f, 0.0f) : float4(1.0f, 0.0f, 0.0f, 0.0f))).xyz;
            r1.xyz = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r1.xyzx) : float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
            r2.xy = asuint((asfloat(int4(v0.xyxx)))).xy;
            r2.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r2.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_5149 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_5149)).y;
            r0.y = asuint((asfloat(uint4(asfloat(r0.yyyy))))).y;
            r2.xyz = (r0.yyyy & uint4(63u, 64u, 128u, 0u)).xyz;
            r0.w = asuint((asfloat((asint(asfloat(r2.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
            r0.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r0.wwww))))).z;
            r3.xyzw = asuint((asuint(asfloat(r0.zzzz)) != 0u ? float4(0.0f, 0.0f, 0.0f, 1.0f) : float4(1.0f, 0.0f, 0.0f, 0.0f))).xyzw;
            r1.w = asuint(((0.0f).xxxx)).w;
            r4.xyzw = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r3.xyzw) : asfloat(r1.wwwz))).xyzw;
            r5.xyzw = asuint((asuint(asfloat(r2.yyyy)) != 0u ? float4(0.0f, 0.0f, 1.0f, 0.0f) : float4(0.0f, 1.0f, 0.0f, 0.0f))).xyzw;
            r3.xyzw = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r3.xzzw) : asfloat(r5.xyzw))).xyzw;
        }
    }
    else {
        uint4 r5 = 0u;

        v0.xyzw = input.sv_position0;

        precise float4 fxo_shader_fxo_precise_0 = (-float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).zwzz) + float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
        r0.xy = asuint((min(asfloat(r0.xyxx), float4(1.0f, 1.0f, 0.0f, 0.0f)))).xy;
        precise float4 fxo_shader_fxo_precise_303 = mad(asfloat(r0.xyxx), float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx, float4(-1.0f, -1.0f, 0.0f, 0.0f));
        r0.xy = asuint((fxo_shader_fxo_precise_303)).xy;
        r0.xy = asuint((asfloat(uint4(asfloat(r0.xyxx))))).xy;
        r0.xy = asuint((float4(r0.xyxx))).xy;
        r0.zw = asuint((trunc(v0.xxxy))).zw;
        precise float4 fxo_shader_fxo_precise_638 = asfloat(r0.zwzw) + float4(-2.0f, 0.0f, 2.0f, 0.0f);
        r1.xyzw = asuint((fxo_shader_fxo_precise_638)).xyzw;
        r1.zw = asuint((min(asfloat(r0.xxxw), asfloat(r1.zzzw)))).zw;
        r2.xy = asuint((asfloat(int4(abs(asfloat(r1.xyxx)))))).xy;
        r1.xy = asuint((asfloat(int4(asfloat(r1.zwzz))))).xy;
        r1.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        r1.xyzw = asuint((g_maskMap.Load(asint(asfloat(r1.xyzw)).xyz).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_1095 = mad(asfloat(r1.xxxx), (255.0f).xxxx, (0.5f).xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_1095)).x;
        r0.x = asuint((asfloat(uint4(asfloat(r0.xxxx))))).x;
        r1.x = (r0.xxxx & (63u).xxxx).x;
        r2.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r2.xyzw)).xyz).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_1455 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
        r1.y = asuint((fxo_shader_fxo_precise_1455)).y;
        r1.y = asuint((asfloat(uint4(asfloat(r1.yyyy))))).y;
        r1.z = (r1.yyyy & (63u).xxxx).z;
        r0.x = asuint((asfloat(asuint(asfloat(r0.xxxx)) | asuint(asfloat(r1.yyyy))))).x;
        r0.x = (r0.xxxx & (63u).xxxx).x;
        r1.y = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.zzzz))).y;
        r1.y = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.yyyy))).y;
        precise float4 fxo_shader_fxo_precise_1987 = asfloat(r0.zwzw) + float4(0.0f, -2.0f, 0.0f, 2.0f);
        r2.xyzw = asuint((fxo_shader_fxo_precise_1987)).xyzw;
        r0.yz = asuint((min(asfloat(r0.zzyz), asfloat(r2.zzwz)))).yz;
        r2.xy = asuint((asfloat(int4(abs(asfloat(r2.xyxx)))))).xy;
        r3.xy = asuint((asfloat(int4(asfloat(r0.yzyy))))).xy;
        r2.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r2.xyzw)).xyz).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_2448 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
        r0.y = asuint((fxo_shader_fxo_precise_2448)).y;
        r0.y = asuint((asfloat(uint4(asfloat(r0.yyyy))))).y;
        r0.z = (r0.yyyy & (63u).xxxx).z;
        r0.w = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.zzzz) : asfloat(r1.yyyy))).w;
        r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r3.xyzw)).xyz).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_2901 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
        r1.w = asuint((fxo_shader_fxo_precise_2901)).w;
        r1.w = asuint((asfloat(uint4(asfloat(r1.wwww))))).w;
        r2.x = (r1.wwww & (63u).xxxx).x;
        r0.y = asuint((asfloat(asuint(asfloat(r0.yyyy)) | asuint(asfloat(r1.wwww))))).y;
        r0.y = (r0.yyyy & (63u).xxxx).y;
        r0.xy = asuint((asfloat((asint(asfloat(r0.xyxx)) != asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
        r0.w = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.xxxx) : asfloat(r0.wwww))).w;
        r0.w = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).w;
        r1.w = asuint((asfloat((asint(asfloat(r0.zzzz)) != asint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
        r0.z = asuint((asfloat((asint(asfloat(r0.zzzz)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).z;
        r2.x = asuint((asfloat((asint(asfloat(r2.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).x;
        r0.w = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r0.wwww) : asfloat(r1.yyyy))).w;
        r0.y = (r0.yyyy & r1.wwww).y;
        r0.y = (r0.wwww & r0.yyyy).y;
        r0.w = asuint((asfloat((asint(asfloat(r1.xxxx)) != asint(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).w;
        r1.xz = asuint((asfloat((asint(asfloat(r1.xxzx)) == asint(float4(asfloat(1u), 0.0f, asfloat(1u), 0.0f))) ? 0xffffffffu : 0u))).xz;
        r1.x = asuint((asfloat(asuint(asfloat(r1.xxxx)) | asuint(asfloat(r1.zzzz))))).x;
        r0.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r1.xxxx))))).z;
        r0.z = asuint((asfloat(asuint(asfloat(r2.xxxx)) | asuint(asfloat(r0.zzzz))))).z;
        r0.x = (r0.xxxx & r0.wwww).x;
        r0.x = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r1.yyyy) : asfloat(r0.yyyy))).x;
        r0.y = asuint((asfloat((asint(asfloat(r0.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).y;
        r1.xyz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? float4(0.0f, 0.0f, 1.0f, 0.0f) : float4(1.0f, 0.0f, 0.0f, 0.0f))).xyz;
        r1.xyz = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r1.xyzx) : float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
        r2.xy = asuint((asfloat(int4(v0.xyxx)))).xy;
        r2.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
        r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r2.xyzw)).xyz).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_5149 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
        r0.y = asuint((fxo_shader_fxo_precise_5149)).y;
        r0.y = asuint((asfloat(uint4(asfloat(r0.yyyy))))).y;
        r2.xyz = (r0.yyyy & uint4(63u, 64u, 128u, 0u)).xyz;
        r0.w = asuint((asfloat((asint(asfloat(r2.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
        r0.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r0.wwww))))).z;
        r3.xyzw = asuint((asuint(asfloat(r0.zzzz)) != 0u ? float4(0.0f, 0.0f, 0.0f, 1.0f) : float4(1.0f, 0.0f, 0.0f, 0.0f))).xyzw;
        r1.w = asuint(((0.0f).xxxx)).w;
        r4.xyzw = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r3.xyzw) : asfloat(r1.wwwz))).xyzw;
        r5.xyzw = asuint((asuint(asfloat(r2.yyyy)) != 0u ? float4(0.0f, 0.0f, 1.0f, 0.0f) : float4(0.0f, 1.0f, 0.0f, 0.0f))).xyzw;
        r3.xyzw = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r3.xzzw) : asfloat(r5.xyzw))).xyzw;
    }
    if (fxo_selection1 == 0) {
        if (fxo_selection0 == 0) {

            v0.xyzw = input.sv_position0;

            precise float4 fxo_shader_fxo_precise_0 = (-float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).zwzz) + float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
            r0.xy = asuint((min(asfloat(r0.xyxx), float4(1.0f, 1.0f, 0.0f, 0.0f)))).xy;
            precise float4 fxo_shader_fxo_precise_303 = mad(asfloat(r0.xyxx), float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx, float4(-1.0f, -1.0f, 0.0f, 0.0f));
            r0.xy = asuint((fxo_shader_fxo_precise_303)).xy;
            r0.xy = asuint((asfloat(uint4(asfloat(r0.xyxx))))).xy;
            r0.xy = asuint((float4(r0.xyxx))).xy;
            r0.zw = asuint((trunc(v0.xxxy))).zw;
            precise float4 fxo_shader_fxo_precise_638 = asfloat(r0.zwzw) + float4(-2.0f, 0.0f, 2.0f, 0.0f);
            r1.xyzw = asuint((fxo_shader_fxo_precise_638)).xyzw;
            r1.zw = asuint((min(asfloat(r0.xxxw), asfloat(r1.zzzw)))).zw;
            r2.xy = asuint((asfloat(int4(abs(asfloat(r1.xyxx)))))).xy;
            r1.xy = asuint((asfloat(int4(asfloat(r1.zwzz))))).xy;
            r1.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r1.xyzw = asuint((g_maskMap.Load(asint(asfloat(r1.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_1095 = mad(asfloat(r1.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_1095)).x;
            r0.x = asuint((asfloat(uint4(asfloat(r0.xxxx))))).x;
            r1.x = (r0.xxxx & (63u).xxxx).x;
            r2.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r2.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_1455 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r1.y = asuint((fxo_shader_fxo_precise_1455)).y;
            r1.y = asuint((asfloat(uint4(asfloat(r1.yyyy))))).y;
            r1.z = (r1.yyyy & (63u).xxxx).z;
            r0.x = asuint((asfloat(asuint(asfloat(r0.xxxx)) | asuint(asfloat(r1.yyyy))))).x;
            r0.x = (r0.xxxx & (63u).xxxx).x;
            r1.y = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.zzzz))).y;
            r1.y = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.yyyy))).y;
            precise float4 fxo_shader_fxo_precise_1987 = asfloat(r0.zwzw) + float4(0.0f, -2.0f, 0.0f, 2.0f);
            r2.xyzw = asuint((fxo_shader_fxo_precise_1987)).xyzw;
            r0.yz = asuint((min(asfloat(r0.zzyz), asfloat(r2.zzwz)))).yz;
            r2.xy = asuint((asfloat(int4(abs(asfloat(r2.xyxx)))))).xy;
            r3.xy = asuint((asfloat(int4(asfloat(r0.yzyy))))).xy;
            r2.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r2.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_2448 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_2448)).y;
            r0.y = asuint((asfloat(uint4(asfloat(r0.yyyy))))).y;
            r0.z = (r0.yyyy & (63u).xxxx).z;
            r0.w = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.zzzz) : asfloat(r1.yyyy))).w;
            r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r3.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_2901 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_2901)).w;
            r1.w = asuint((asfloat(uint4(asfloat(r1.wwww))))).w;
            r2.x = (r1.wwww & (63u).xxxx).x;
            r0.y = asuint((asfloat(asuint(asfloat(r0.yyyy)) | asuint(asfloat(r1.wwww))))).y;
            r0.y = (r0.yyyy & (63u).xxxx).y;
            r0.xy = asuint((asfloat((asint(asfloat(r0.xyxx)) != asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
            r0.w = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.xxxx) : asfloat(r0.wwww))).w;
            r0.w = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).w;
            r1.w = asuint((asfloat((asint(asfloat(r0.zzzz)) != asint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
            r0.z = asuint((asfloat((asint(asfloat(r0.zzzz)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).z;
            r2.x = asuint((asfloat((asint(asfloat(r2.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).x;
            r0.w = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r0.wwww) : asfloat(r1.yyyy))).w;
            r0.y = (r0.yyyy & r1.wwww).y;
            r0.y = (r0.wwww & r0.yyyy).y;
            r0.w = asuint((asfloat((asint(asfloat(r1.xxxx)) != asint(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).w;
            r1.xz = asuint((asfloat((asint(asfloat(r1.xxzx)) == asint(float4(asfloat(1u), 0.0f, asfloat(1u), 0.0f))) ? 0xffffffffu : 0u))).xz;
            r1.x = asuint((asfloat(asuint(asfloat(r1.xxxx)) | asuint(asfloat(r1.zzzz))))).x;
            r0.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r1.xxxx))))).z;
            r0.z = asuint((asfloat(asuint(asfloat(r2.xxxx)) | asuint(asfloat(r0.zzzz))))).z;
            r0.x = (r0.xxxx & r0.wwww).x;
            r0.x = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r1.yyyy) : asfloat(r0.yyyy))).x;
            r0.y = asuint((asfloat((asint(asfloat(r0.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).y;
            r1.xyz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? float4(0.0f, 0.0f, 1.0f, 0.0f) : float4(1.0f, 0.0f, 0.0f, 0.0f))).xyz;
            r1.xyz = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r1.xyzx) : float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
            r2.xy = asuint((asfloat(int4(v0.xyxx)))).xy;
            r2.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r2.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_5149 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_5149)).y;
            r0.y = asuint((asfloat(uint4(asfloat(r0.yyyy))))).y;
            r2.xy = (r0.yyyy & uint4(63u, 128u, 0u, 0u)).xy;
            r0.w = asuint((asfloat((asint(asfloat(r2.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
            r0.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r0.wwww))))).z;
            r3.xyzw = asuint((asuint(asfloat(r0.zzzz)) != 0u ? float4(0.0f, 0.0f, 0.0f, 1.0f) : float4(1.0f, 0.0f, 0.0f, 0.0f))).xyzw;
            r1.w = asuint(((0.0f).xxxx)).w;
            r4.xyzw = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r3.xyzw) : asfloat(r1.wwwz))).xyzw;
            r3.xyzw = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r3.xzzw) : float4(0.0f, 0.0f, 0.0f, 0.0f))).xyzw;
            r2.xyzw = asuint((asuint(asfloat(r2.yyyy)) != 0u ? asfloat(r3.xyzw) : asfloat(r4.xyzw))).xyzw;
        }
        else {
            r2.xyzw = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r3.xyzw) : asfloat(r4.xyzw))).xyzw;
        }
    }
    else {
        r2.xyzw = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r3.xyzw) : asfloat(r4.xyzw))).xyzw;
    }
    o0.xyzw = (asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xyzw) : asfloat(r1.xyyz)).xyzw;
    output.sv_target0 = o0.xyzw;
    return output;
}

PS_OUTPUT fxo_entry6(VS_OUTPUT_1 input, uniform uint fxo_selection0, uniform uint fxo_selection1)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    if (fxo_selection1 == 0) {
        if (fxo_selection0 == 1) {
            uint4 r5 = 0u;

            v0.xyzw = input.sv_position0;

            precise float4 fxo_shader_fxo_precise_0 = (-float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).zwzz) + float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
            r0.xy = asuint((min(asfloat(r0.xyxx), float4(1.0f, 1.0f, 0.0f, 0.0f)))).xy;
            precise float4 fxo_shader_fxo_precise_303 = mad(asfloat(r0.xyxx), float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx, float4(-1.0f, -1.0f, 0.0f, 0.0f));
            r0.xy = asuint((fxo_shader_fxo_precise_303)).xy;
            r0.xy = asuint((asfloat(uint4(asfloat(r0.xyxx))))).xy;
            r0.xy = asuint((float4(r0.xyxx))).xy;
            r0.zw = asuint((trunc(v0.xxxy))).zw;
            precise float4 fxo_shader_fxo_precise_638 = asfloat(r0.zwzw) + float4(-1.0f, 0.0f, 1.0f, 0.0f);
            r1.xyzw = asuint((fxo_shader_fxo_precise_638)).xyzw;
            r1.zw = asuint((min(asfloat(r0.xxxw), asfloat(r1.zzzw)))).zw;
            r2.xy = asuint((asfloat(int4(abs(asfloat(r1.xyxx)))))).xy;
            r1.xy = asuint((asfloat(int4(asfloat(r1.zwzz))))).xy;
            r1.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r1.xyzw = asuint((g_maskMap.Load(asint(asfloat(r1.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_1095 = mad(asfloat(r1.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_1095)).x;
            r0.x = asuint((asfloat(uint4(asfloat(r0.xxxx))))).x;
            r1.x = (r0.xxxx & (63u).xxxx).x;
            r2.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r2.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_1455 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r1.y = asuint((fxo_shader_fxo_precise_1455)).y;
            r1.y = asuint((asfloat(uint4(asfloat(r1.yyyy))))).y;
            r1.z = (r1.yyyy & (63u).xxxx).z;
            r0.x = asuint((asfloat(asuint(asfloat(r0.xxxx)) | asuint(asfloat(r1.yyyy))))).x;
            r0.x = (r0.xxxx & (63u).xxxx).x;
            r1.y = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.zzzz))).y;
            r1.y = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.yyyy))).y;
            precise float4 fxo_shader_fxo_precise_1987 = asfloat(r0.zwzw) + float4(0.0f, -1.0f, 0.0f, 1.0f);
            r2.xyzw = asuint((fxo_shader_fxo_precise_1987)).xyzw;
            r0.yz = asuint((min(asfloat(r0.zzyz), asfloat(r2.zzwz)))).yz;
            r2.xy = asuint((asfloat(int4(abs(asfloat(r2.xyxx)))))).xy;
            r3.xy = asuint((asfloat(int4(asfloat(r0.yzyy))))).xy;
            r2.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r2.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_2448 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_2448)).y;
            r0.y = asuint((asfloat(uint4(asfloat(r0.yyyy))))).y;
            r0.z = (r0.yyyy & (63u).xxxx).z;
            r0.w = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.zzzz) : asfloat(r1.yyyy))).w;
            r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r3.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_2901 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_2901)).w;
            r1.w = asuint((asfloat(uint4(asfloat(r1.wwww))))).w;
            r2.x = (r1.wwww & (63u).xxxx).x;
            r0.y = asuint((asfloat(asuint(asfloat(r0.yyyy)) | asuint(asfloat(r1.wwww))))).y;
            r0.y = (r0.yyyy & (63u).xxxx).y;
            r0.xy = asuint((asfloat((asint(asfloat(r0.xyxx)) != asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
            r0.w = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.xxxx) : asfloat(r0.wwww))).w;
            r0.w = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).w;
            r1.w = asuint((asfloat((asint(asfloat(r0.zzzz)) != asint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
            r0.z = asuint((asfloat((asint(asfloat(r0.zzzz)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).z;
            r2.x = asuint((asfloat((asint(asfloat(r2.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).x;
            r0.w = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r0.wwww) : asfloat(r1.yyyy))).w;
            r0.y = (r0.yyyy & r1.wwww).y;
            r0.y = (r0.wwww & r0.yyyy).y;
            r0.w = asuint((asfloat((asint(asfloat(r1.xxxx)) != asint(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).w;
            r1.xz = asuint((asfloat((asint(asfloat(r1.xxzx)) == asint(float4(asfloat(1u), 0.0f, asfloat(1u), 0.0f))) ? 0xffffffffu : 0u))).xz;
            r1.x = asuint((asfloat(asuint(asfloat(r1.xxxx)) | asuint(asfloat(r1.zzzz))))).x;
            r0.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r1.xxxx))))).z;
            r0.z = asuint((asfloat(asuint(asfloat(r2.xxxx)) | asuint(asfloat(r0.zzzz))))).z;
            r0.x = (r0.xxxx & r0.wwww).x;
            r0.x = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r1.yyyy) : asfloat(r0.yyyy))).x;
            r0.y = asuint((asfloat((asint(asfloat(r0.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).y;
            precise float4 fxo_shader_fxo_precise_4728 = float4(g_edgeColor.x, g_edgeColor.y, g_edgeColor.z, g_edgeColor.w).xyzw * float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_4728)).xyzw;
            r2.xyzw = asuint((asuint(asfloat(r0.yyyy)) != 0u ? float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw : asfloat(r1.xyzw))).xyzw;
            r2.xyzw = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r2.xyzw) : float4(0.0f, 0.0f, 0.0f, 0.0f))).xyzw;
            r3.w = asuint((asfloat(r2.wwww))).w;
            r4.xy = asuint((asfloat(int4(v0.xyxx)))).xy;
            r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r4.xyzw = asuint((g_maskMap.Load(asint(asfloat(r4.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_5455 = mad(asfloat(r4.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_5455)).y;
            r0.y = asuint((asfloat(uint4(asfloat(r0.yyyy))))).y;
            r3.yz = (r0.yyyy & uint4(0u, 63u, 128u, 0u)).yz;
            r0.w = asuint((asfloat((asint(asfloat(r3.yyyy)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
            r0.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r0.wwww))))).z;
            r1.xyzw = asuint((asuint(asfloat(r0.zzzz)) != 0u ? float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw : asfloat(r1.xyzw))).xyzw;
            r3.x = asuint(((0.0f).xxxx)).x;
            r4.xyzw = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r1.xyzw) : asfloat(r3.xxxw))).xyzw;
            precise float4 fxo_shader_fxo_precise_6169 = float4(g_destructibleOverlayColor1.x, g_destructibleOverlayColor1.y, g_destructibleOverlayColor1.z, g_destructibleOverlayColor1.w).xyzw * float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw;
            r5.xyzw = asuint((fxo_shader_fxo_precise_6169)).xyzw;
            r1.xyzw = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r1.xyzw) : asfloat(r5.xyzw))).xyzw;
        }
        else if (fxo_selection0 == 2) {
            uint4 r5 = 0u;

            v0.xyzw = input.sv_position0;

            r0.xy = asuint((asfloat(int4(v0.xyxx)))).xy;
            precise float4 fxo_shader_fxo_precise_49 = (-float4(g_targetSSCenter.x, g_targetSSCenter.y, g_targetSSCenter.z, g_targetSSCenter.w).xyxx) + float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx;
            r1.xy = asuint((fxo_shader_fxo_precise_49)).xy;
            precise float4 fxo_shader_fxo_precise_286 = asfloat(r1.xyxx) + v0.xyxx;
            r1.xy = asuint((fxo_shader_fxo_precise_286)).xy;
            precise float4 fxo_shader_fxo_precise_395 = asfloat(r1.xyxx) / float4(g_overlayTextureSize.x, g_overlayTextureSize.y, g_overlayTextureSize.z, g_overlayTextureSize.w).zwzz;
            r1.xy = asuint((fxo_shader_fxo_precise_395)).xy;
            precise float4 fxo_shader_fxo_precise_604 = asfloat(r1.xyxx) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r1.xy = asuint((fxo_shader_fxo_precise_604)).xy;
            r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r0.xyzw = asuint((g_maskMap.Load(asint(asfloat(r0.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_909 = mad(asfloat(r0.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_909)).x;
            precise float4 fxo_shader_fxo_precise_1035 = (-float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).zzwz) + float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
            r0.yz = asuint((fxo_shader_fxo_precise_1035)).yz;
            r0.yz = asuint((min(asfloat(r0.yyzy), float4(0.0f, 1.0f, 1.0f, 0.0f)))).yz;
            precise float4 fxo_shader_fxo_precise_1344 = mad(asfloat(r0.yyzy), float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxyx, float4(0.0f, -1.0f, -1.0f, 0.0f));
            r0.yz = asuint((fxo_shader_fxo_precise_1344)).yz;
            r2.zw = asuint((trunc(v0.xxxy))).zw;
            precise float4 fxo_shader_fxo_precise_1584 = asfloat(r2.zwzw) + float4(-1.0f, 0.0f, 1.0f, 0.0f);
            r3.xyzw = asuint((fxo_shader_fxo_precise_1584)).xyzw;
            r4.xy = asuint((asfloat(int4(abs(asfloat(r3.xyxx)))))).xy;
            r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r4.xyzw = asuint((g_maskMap.Load(asint(asfloat(r4.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_1921 = mad(asfloat(r4.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.w = asuint((fxo_shader_fxo_precise_1921)).w;
            r0.xyzw = asuint((asfloat(uint4(asfloat(r0.xyzw))))).xyzw;
            r1.z = (r0.wwww & (63u).xxxx).z;
            r2.xy = asuint((float4(r0.yzyy))).xy;
            r0.yz = asuint((min(asfloat(r2.xxwx), asfloat(r3.zzwz)))).yz;
            r3.xy = asuint((asfloat(int4(asfloat(r0.yzyy))))).xy;
            r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r3.xyzw = asuint((g_maskMap.Load(asint(asfloat(r3.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_2453 = mad(asfloat(r3.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_2453)).y;
            r0.y = asuint((asfloat(uint4(asfloat(r0.yyyy))))).y;
            r0.z = (r0.yyyy & (63u).xxxx).z;
            precise float4 fxo_shader_fxo_precise_2677 = asfloat(r2.zwzw) + float4(0.0f, -1.0f, 0.0f, 1.0f);
            r3.xyzw = asuint((fxo_shader_fxo_precise_2677)).xyzw;
            r4.xy = asuint((asfloat(int4(abs(asfloat(r3.xyxx)))))).xy;
            r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r4.xyzw = asuint((g_maskMap.Load(asint(asfloat(r4.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_3014 = mad(asfloat(r4.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_3014)).w;
            r1.w = asuint((asfloat(uint4(asfloat(r1.wwww))))).w;
            r2.x = (r1.wwww & (63u).xxxx).x;
            r2.yz = asuint((min(asfloat(r2.zzyz), asfloat(r3.zzwz)))).yz;
            r3.xy = asuint((asfloat(int4(asfloat(r2.yzyy))))).xy;
            r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r3.xyzw = asuint((g_maskMap.Load(asint(asfloat(r3.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_3498 = mad(asfloat(r3.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r2.y = asuint((fxo_shader_fxo_precise_3498)).y;
            r2.y = asuint((asfloat(uint4(asfloat(r2.yyyy))))).y;
            r2.z = (r2.yyyy & (63u).xxxx).z;
            r2.w = asuint((asfloat((asint(asfloat(r0.zzzz)) != asint(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).w;
            r3.x = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.zzzz) : asfloat(r1.zzzz))).x;
            r3.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.zzzz) : asfloat(r3.xxxx))).x;
            r0.y = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r0.yyyy))))).y;
            r0.y = (r0.yyyy & (63u).xxxx).y;
            r0.y = asuint((asfloat((asint(asfloat(r0.yyyy)) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
            r0.y = (r0.yyyy & r2.wwww).y;
            r0.w = asuint((asfloat((asint(asfloat(r2.zzzz)) != asint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
            r2.w = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.xxxx) : asfloat(r3.xxxx))).w;
            r2.w = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).w;
            r2.w = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.wwww))).w;
            r1.w = asuint((asfloat(asuint(asfloat(r1.wwww)) | asuint(asfloat(r2.yyyy))))).w;
            r1.w = (r1.wwww & (63u).xxxx).w;
            r1.w = asuint((asfloat((asint(asfloat(r1.wwww)) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
            r2.y = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r2.wwww) : asfloat(r3.xxxx))).y;
            r0.w = (r0.wwww & r1.wwww).w;
            r0.w = (r2.yyyy & r0.wwww).w;
            r0.y = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r3.xxxx) : asfloat(r0.wwww))).y;
            r0.w = asuint((asfloat((asint(asfloat(r0.yyyy)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
            precise float4 fxo_shader_fxo_precise_5229 = float4(g_edgeColor.x, g_edgeColor.y, g_edgeColor.z, g_edgeColor.w).xyzw * float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw;
            r3.xyzw = asuint((fxo_shader_fxo_precise_5229)).xyzw;
            r4.xyzw = asuint((asuint(asfloat(r0.wwww)) != 0u ? float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw : asfloat(r3.xyzw))).xyzw;
            r4.xyzw = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r4.xyzw) : float4(0.0f, 0.0f, 0.0f, 0.0f))).xyzw;
            r5.xyzw = asuint((tex2D(g_destructibleOverlayTextureSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
            if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                r0.w = asuint((asfloat((asint(asfloat(r1.zzzz)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.z = asuint((asfloat((asint(asfloat(r0.zzzz)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).z;
                r0.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r0.wwww))))).z;
                r0.w = asuint((asfloat((asint(asfloat(r2.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.z = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r0.zzzz))))).z;
                r0.w = asuint((asfloat((asint(asfloat(r2.zzzz)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.z = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r0.zzzz))))).z;
                r0.xw = (r0.xxxx & uint4(63u, 0u, 0u, 128u)).xw;
                r0.x = asuint((asfloat((asint(asfloat(r0.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).x;
                r0.x = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r0.xxxx))))).x;
                if (asuint((asfloat(r0.wwww)).x) != 0u) {
                    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
                        o0.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw : asfloat(r3.xyzw)).xyzw;
                    }
                    else {
                        precise float4 fxo_shader_fxo_precise_7103 = asfloat(r5.yyyy) * float4(g_destructibleOverlayColor2.x, g_destructibleOverlayColor2.y, g_destructibleOverlayColor2.z, g_destructibleOverlayColor2.w).xyzw;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_7103)).xyzw;
                        precise float4 fxo_shader_fxo_precise_7370 = mad(float4(g_destructibleOverlayColor1.x, g_destructibleOverlayColor1.y, g_destructibleOverlayColor1.z, g_destructibleOverlayColor1.w).xyzw, asfloat(r5.xxxx), asfloat(r1.xyzw));
                        r1.xyzw = asuint((fxo_shader_fxo_precise_7370)).xyzw;
                        precise float4 fxo_shader_fxo_precise_7659 = asfloat(r1.xyzw) * float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw;
                        r1.xyzw = asuint((fxo_shader_fxo_precise_7659)).xyzw;
                        precise float4 fxo_shader_fxo_precise_7862 = asfloat(r1.xyzw) * float4(g_destructibleOverlayTint.x, g_destructibleOverlayTint.y, g_destructibleOverlayTint.z, g_destructibleOverlayTint.w).xyzw;
                        o0.xyzw = (fxo_shader_fxo_precise_7862).xyzw;
                    }
                }
                else {
                    r1.xyzw = asuint((asuint(asfloat(r0.xxxx)) != 0u ? float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw : asfloat(r3.xyzw))).xyzw;
                    r4.x = asuint(((0.0f).xxxx)).x;
                    o0.xyzw = (asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r1.xyzw) : asfloat(r4.xxxw)).xyzw;
                }
            }
            else {
                o0.xyzw = (asfloat(r4.xyzw)).xyzw;
            }
        }
    }
    else if (fxo_selection1 == 1) {
        if (fxo_selection0 == 1) {
            uint4 r5 = 0u;
            uint4 r6 = 0u;

            v0.xyzw = input.sv_position0;

            precise float4 fxo_shader_fxo_precise_0 = (-float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).zwzz) + float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
            r0.xy = asuint((min(asfloat(r0.xyxx), float4(1.0f, 1.0f, 0.0f, 0.0f)))).xy;
            precise float4 fxo_shader_fxo_precise_303 = mad(asfloat(r0.xyxx), float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx, float4(-1.0f, -1.0f, 0.0f, 0.0f));
            r0.xy = asuint((fxo_shader_fxo_precise_303)).xy;
            r0.xy = asuint((asfloat(uint4(asfloat(r0.xyxx))))).xy;
            r0.xy = asuint((float4(r0.xyxx))).xy;
            r0.zw = asuint((trunc(v0.xxxy))).zw;
            precise float4 fxo_shader_fxo_precise_638 = asfloat(r0.zwzw) + float4(-1.0f, 0.0f, 1.0f, 0.0f);
            r1.xyzw = asuint((fxo_shader_fxo_precise_638)).xyzw;
            r1.zw = asuint((min(asfloat(r0.xxxw), asfloat(r1.zzzw)))).zw;
            r2.xy = asuint((asfloat(int4(abs(asfloat(r1.xyxx)))))).xy;
            r1.xy = asuint((asfloat(int4(asfloat(r1.zwzz))))).xy;
            r1.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r1.xyzw = asuint((g_maskMap.Load(asint(asfloat(r1.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_1095 = mad(asfloat(r1.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_1095)).x;
            r0.x = asuint((asfloat(uint4(asfloat(r0.xxxx))))).x;
            r1.x = (r0.xxxx & (63u).xxxx).x;
            r2.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r2.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_1455 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r1.y = asuint((fxo_shader_fxo_precise_1455)).y;
            r1.y = asuint((asfloat(uint4(asfloat(r1.yyyy))))).y;
            r1.z = (r1.yyyy & (63u).xxxx).z;
            r0.x = asuint((asfloat(asuint(asfloat(r0.xxxx)) | asuint(asfloat(r1.yyyy))))).x;
            r0.x = (r0.xxxx & (63u).xxxx).x;
            r1.y = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.zzzz))).y;
            r1.y = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.yyyy))).y;
            precise float4 fxo_shader_fxo_precise_1987 = asfloat(r0.zwzw) + float4(0.0f, -1.0f, 0.0f, 1.0f);
            r2.xyzw = asuint((fxo_shader_fxo_precise_1987)).xyzw;
            r0.yz = asuint((min(asfloat(r0.zzyz), asfloat(r2.zzwz)))).yz;
            r2.xy = asuint((asfloat(int4(abs(asfloat(r2.xyxx)))))).xy;
            r3.xy = asuint((asfloat(int4(asfloat(r0.yzyy))))).xy;
            r2.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r2.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_2448 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_2448)).y;
            r0.y = asuint((asfloat(uint4(asfloat(r0.yyyy))))).y;
            r0.z = (r0.yyyy & (63u).xxxx).z;
            r0.w = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.zzzz) : asfloat(r1.yyyy))).w;
            r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r3.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_2901 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_2901)).w;
            r1.w = asuint((asfloat(uint4(asfloat(r1.wwww))))).w;
            r2.x = (r1.wwww & (63u).xxxx).x;
            r0.y = asuint((asfloat(asuint(asfloat(r0.yyyy)) | asuint(asfloat(r1.wwww))))).y;
            r0.y = (r0.yyyy & (63u).xxxx).y;
            r0.xy = asuint((asfloat((asint(asfloat(r0.xyxx)) != asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
            r0.w = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.xxxx) : asfloat(r0.wwww))).w;
            r0.w = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).w;
            r1.w = asuint((asfloat((asint(asfloat(r0.zzzz)) != asint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
            r0.z = asuint((asfloat((asint(asfloat(r0.zzzz)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).z;
            r2.x = asuint((asfloat((asint(asfloat(r2.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).x;
            r0.w = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r0.wwww) : asfloat(r1.yyyy))).w;
            r0.y = (r0.yyyy & r1.wwww).y;
            r0.y = (r0.wwww & r0.yyyy).y;
            r0.w = asuint((asfloat((asint(asfloat(r1.xxxx)) != asint(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).w;
            r1.xz = asuint((asfloat((asint(asfloat(r1.xxzx)) == asint(float4(asfloat(1u), 0.0f, asfloat(1u), 0.0f))) ? 0xffffffffu : 0u))).xz;
            r1.x = asuint((asfloat(asuint(asfloat(r1.xxxx)) | asuint(asfloat(r1.zzzz))))).x;
            r0.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r1.xxxx))))).z;
            r0.z = asuint((asfloat(asuint(asfloat(r2.xxxx)) | asuint(asfloat(r0.zzzz))))).z;
            r0.x = (r0.xxxx & r0.wwww).x;
            r0.x = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r1.yyyy) : asfloat(r0.yyyy))).x;
            r0.y = asuint((asfloat((asint(asfloat(r0.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).y;
            precise float4 fxo_shader_fxo_precise_4728 = float4(g_edgeColor.x, g_edgeColor.y, g_edgeColor.z, g_edgeColor.w).xyzw * float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_4728)).xyzw;
            r2.xyzw = asuint((asuint(asfloat(r0.yyyy)) != 0u ? float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw : asfloat(r1.xyzw))).xyzw;
            r2.xyzw = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r2.xyzw) : float4(0.0f, 0.0f, 0.0f, 0.0f))).xyzw;
            r3.w = asuint((asfloat(r2.wwww))).w;
            r4.xy = asuint((asfloat(int4(v0.xyxx)))).xy;
            r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r4.xyzw = asuint((g_maskMap.Load(asint(asfloat(r4.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_5455 = mad(asfloat(r4.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_5455)).y;
            r0.y = asuint((asfloat(uint4(asfloat(r0.yyyy))))).y;
            r4.xyz = (r0.yyyy & uint4(63u, 64u, 128u, 0u)).xyz;
            r0.w = asuint((asfloat((asint(asfloat(r4.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
            r0.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r0.wwww))))).z;
            r1.xyzw = asuint((asuint(asfloat(r0.zzzz)) != 0u ? float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw : asfloat(r1.xyzw))).xyzw;
            r3.x = asuint(((0.0f).xxxx)).x;
            r3.xyzw = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r1.xyzw) : asfloat(r3.xxxw))).xyzw;
            precise float4 fxo_shader_fxo_precise_6172 = float4(g_overlayColor1.x, g_overlayColor1.y, g_overlayColor1.z, g_overlayColor1.w).xyzw * float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw;
            r5.xyzw = asuint((fxo_shader_fxo_precise_6172)).xyzw;
            precise float4 fxo_shader_fxo_precise_6422 = float4(g_destructibleOverlayColor1.x, g_destructibleOverlayColor1.y, g_destructibleOverlayColor1.z, g_destructibleOverlayColor1.w).xyzw * float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw;
            r6.xyzw = asuint((fxo_shader_fxo_precise_6422)).xyzw;
            r5.xyzw = asuint((asuint(asfloat(r4.yyyy)) != 0u ? asfloat(r6.xyzw) : asfloat(r5.xyzw))).xyzw;
            r1.xyzw = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r1.xyzw) : asfloat(r5.xyzw))).xyzw;
        }
        else if (fxo_selection0 == 2) {
            uint4 r5 = 0u;

            v0.xyzw = input.sv_position0;

            r0.xy = asuint((asfloat(int4(v0.xyxx)))).xy;
            precise float4 fxo_shader_fxo_precise_49 = (-float4(g_targetSSCenter.x, g_targetSSCenter.y, g_targetSSCenter.z, g_targetSSCenter.w).xyxx) + float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx;
            r1.xy = asuint((fxo_shader_fxo_precise_49)).xy;
            precise float4 fxo_shader_fxo_precise_286 = asfloat(r1.xyxx) + v0.xyxx;
            r1.xy = asuint((fxo_shader_fxo_precise_286)).xy;
            precise float4 fxo_shader_fxo_precise_395 = asfloat(r1.xyxx) / float4(g_overlayTextureSize.x, g_overlayTextureSize.y, g_overlayTextureSize.z, g_overlayTextureSize.w).zwzz;
            r1.xy = asuint((fxo_shader_fxo_precise_395)).xy;
            precise float4 fxo_shader_fxo_precise_604 = asfloat(r1.xyxx) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r1.xy = asuint((fxo_shader_fxo_precise_604)).xy;
            r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r0.xyzw = asuint((g_maskMap.Load(asint(asfloat(r0.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_909 = mad(asfloat(r0.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_909)).x;
            precise float4 fxo_shader_fxo_precise_1035 = (-float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).zzwz) + float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
            r0.yz = asuint((fxo_shader_fxo_precise_1035)).yz;
            r0.yz = asuint((min(asfloat(r0.yyzy), float4(0.0f, 1.0f, 1.0f, 0.0f)))).yz;
            precise float4 fxo_shader_fxo_precise_1344 = mad(asfloat(r0.yyzy), float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxyx, float4(0.0f, -1.0f, -1.0f, 0.0f));
            r0.yz = asuint((fxo_shader_fxo_precise_1344)).yz;
            r2.zw = asuint((trunc(v0.xxxy))).zw;
            precise float4 fxo_shader_fxo_precise_1584 = asfloat(r2.zwzw) + float4(-1.0f, 0.0f, 1.0f, 0.0f);
            r3.xyzw = asuint((fxo_shader_fxo_precise_1584)).xyzw;
            r4.xy = asuint((asfloat(int4(abs(asfloat(r3.xyxx)))))).xy;
            r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r4.xyzw = asuint((g_maskMap.Load(asint(asfloat(r4.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_1921 = mad(asfloat(r4.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.w = asuint((fxo_shader_fxo_precise_1921)).w;
            r0.xyzw = asuint((asfloat(uint4(asfloat(r0.xyzw))))).xyzw;
            r1.z = (r0.wwww & (63u).xxxx).z;
            r2.xy = asuint((float4(r0.yzyy))).xy;
            r0.yz = asuint((min(asfloat(r2.xxwx), asfloat(r3.zzwz)))).yz;
            r3.xy = asuint((asfloat(int4(asfloat(r0.yzyy))))).xy;
            r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r3.xyzw = asuint((g_maskMap.Load(asint(asfloat(r3.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_2453 = mad(asfloat(r3.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_2453)).y;
            r0.y = asuint((asfloat(uint4(asfloat(r0.yyyy))))).y;
            r0.z = (r0.yyyy & (63u).xxxx).z;
            precise float4 fxo_shader_fxo_precise_2677 = asfloat(r2.zwzw) + float4(0.0f, -1.0f, 0.0f, 1.0f);
            r3.xyzw = asuint((fxo_shader_fxo_precise_2677)).xyzw;
            r4.xy = asuint((asfloat(int4(abs(asfloat(r3.xyxx)))))).xy;
            r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r4.xyzw = asuint((g_maskMap.Load(asint(asfloat(r4.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_3014 = mad(asfloat(r4.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_3014)).w;
            r1.w = asuint((asfloat(uint4(asfloat(r1.wwww))))).w;
            r2.x = (r1.wwww & (63u).xxxx).x;
            r2.yz = asuint((min(asfloat(r2.zzyz), asfloat(r3.zzwz)))).yz;
            r3.xy = asuint((asfloat(int4(asfloat(r2.yzyy))))).xy;
            r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r3.xyzw = asuint((g_maskMap.Load(asint(asfloat(r3.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_3498 = mad(asfloat(r3.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r2.y = asuint((fxo_shader_fxo_precise_3498)).y;
            r2.y = asuint((asfloat(uint4(asfloat(r2.yyyy))))).y;
            r2.z = (r2.yyyy & (63u).xxxx).z;
            r2.w = asuint((asfloat((asint(asfloat(r0.zzzz)) != asint(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).w;
            r3.x = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.zzzz) : asfloat(r1.zzzz))).x;
            r3.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.zzzz) : asfloat(r3.xxxx))).x;
            r0.y = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r0.yyyy))))).y;
            r0.y = (r0.yyyy & (63u).xxxx).y;
            r0.y = asuint((asfloat((asint(asfloat(r0.yyyy)) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
            r0.y = (r0.yyyy & r2.wwww).y;
            r0.w = asuint((asfloat((asint(asfloat(r2.zzzz)) != asint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
            r2.w = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.xxxx) : asfloat(r3.xxxx))).w;
            r2.w = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).w;
            r2.w = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.wwww))).w;
            r1.w = asuint((asfloat(asuint(asfloat(r1.wwww)) | asuint(asfloat(r2.yyyy))))).w;
            r1.w = (r1.wwww & (63u).xxxx).w;
            r1.w = asuint((asfloat((asint(asfloat(r1.wwww)) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
            r2.y = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r2.wwww) : asfloat(r3.xxxx))).y;
            r0.w = (r0.wwww & r1.wwww).w;
            r0.w = (r2.yyyy & r0.wwww).w;
            r0.y = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r3.xxxx) : asfloat(r0.wwww))).y;
            r0.w = asuint((asfloat((asint(asfloat(r0.yyyy)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
            precise float4 fxo_shader_fxo_precise_5229 = float4(g_edgeColor.x, g_edgeColor.y, g_edgeColor.z, g_edgeColor.w).xyzw * float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw;
            r3.xyzw = asuint((fxo_shader_fxo_precise_5229)).xyzw;
            r4.xyzw = asuint((asuint(asfloat(r0.wwww)) != 0u ? float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw : asfloat(r3.xyzw))).xyzw;
            r4.xyzw = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r4.xyzw) : float4(0.0f, 0.0f, 0.0f, 0.0f))).xyzw;
            r5.xyzw = asuint((tex2D(g_destructibleOverlayTextureSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
            if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                r0.w = asuint((asfloat((asint(asfloat(r1.zzzz)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.z = asuint((asfloat((asint(asfloat(r0.zzzz)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).z;
                r0.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r0.wwww))))).z;
                r0.w = asuint((asfloat((asint(asfloat(r2.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.z = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r0.zzzz))))).z;
                r0.w = asuint((asfloat((asint(asfloat(r2.zzzz)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.z = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r0.zzzz))))).z;
                r1.xy = (r0.xxxx & uint4(63u, 128u, 0u, 0u)).xy;
                r0.w = asuint((asfloat((asint(asfloat(r1.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r0.wwww))))).z;
                if (asuint((asfloat(r1.yyyy)).x) != 0u) {
                    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
                        o0.xyzw = (asuint(asfloat(r0.zzzz)) != 0u ? float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw : asfloat(r3.xyzw)).xyzw;
                    }
                    else {
                        r0.x = (r0.xxxx & (64u).xxxx).x;
                        if (asuint((asfloat(r0.xxxx)).x) == 0u) {
                            precise float4 fxo_shader_fxo_precise_7210 = float4(g_overlayColor1.x, g_overlayColor1.y, g_overlayColor1.z, g_overlayColor1.w).xyzw * float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw;
                            o0.xyzw = (fxo_shader_fxo_precise_7210).xyzw;
                        }
                        else {
                            precise float4 fxo_shader_fxo_precise_7525 = asfloat(r5.yyyy) * float4(g_destructibleOverlayColor2.x, g_destructibleOverlayColor2.y, g_destructibleOverlayColor2.z, g_destructibleOverlayColor2.w).xyzw;
                            r1.xyzw = asuint((fxo_shader_fxo_precise_7525)).xyzw;
                            precise float4 fxo_shader_fxo_precise_7800 = mad(float4(g_destructibleOverlayColor1.x, g_destructibleOverlayColor1.y, g_destructibleOverlayColor1.z, g_destructibleOverlayColor1.w).xyzw, asfloat(r5.xxxx), asfloat(r1.xyzw));
                            r1.xyzw = asuint((fxo_shader_fxo_precise_7800)).xyzw;
                            precise float4 fxo_shader_fxo_precise_8097 = asfloat(r1.xyzw) * float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw;
                            r1.xyzw = asuint((fxo_shader_fxo_precise_8097)).xyzw;
                            precise float4 fxo_shader_fxo_precise_8308 = asfloat(r1.xyzw) * float4(g_destructibleOverlayTint.x, g_destructibleOverlayTint.y, g_destructibleOverlayTint.z, g_destructibleOverlayTint.w).xyzw;
                            o0.xyzw = (fxo_shader_fxo_precise_8308).xyzw;
                        }
                    }
                }
                else {
                    r1.xyzw = asuint((asuint(asfloat(r0.zzzz)) != 0u ? float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw : asfloat(r3.xyzw))).xyzw;
                    r4.x = asuint(((0.0f).xxxx)).x;
                    o0.xyzw = (asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r1.xyzw) : asfloat(r4.xxxw)).xyzw;
                }
            }
            else {
                o0.xyzw = (asfloat(r4.xyzw)).xyzw;
            }
        }
    }
    else {
        if (fxo_selection0 == 0) {
            uint4 r5 = 0u;

            v0.xyzw = input.sv_position0;

            r0.xy = asuint((asfloat(int4(v0.xyxx)))).xy;
            precise float4 fxo_shader_fxo_precise_49 = (-float4(g_targetSSCenter.x, g_targetSSCenter.y, g_targetSSCenter.z, g_targetSSCenter.w).xyxx) + float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx;
            r1.xy = asuint((fxo_shader_fxo_precise_49)).xy;
            precise float4 fxo_shader_fxo_precise_286 = asfloat(r1.xyxx) + v0.xyxx;
            r1.xy = asuint((fxo_shader_fxo_precise_286)).xy;
            precise float4 fxo_shader_fxo_precise_395 = asfloat(r1.xyxx) / float4(g_overlayTextureSize.x, g_overlayTextureSize.y, g_overlayTextureSize.z, g_overlayTextureSize.w).xyxx;
            r1.xy = asuint((fxo_shader_fxo_precise_395)).xy;
            precise float4 fxo_shader_fxo_precise_604 = asfloat(r1.xyxx) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r1.xy = asuint((fxo_shader_fxo_precise_604)).xy;
            r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r0.xyzw = asuint((g_maskMap.Load(asint(asfloat(r0.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_909 = mad(asfloat(r0.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_909)).x;
            precise float4 fxo_shader_fxo_precise_1035 = (-float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).zzwz) + float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
            r0.yz = asuint((fxo_shader_fxo_precise_1035)).yz;
            r0.yz = asuint((min(asfloat(r0.yyzy), float4(0.0f, 1.0f, 1.0f, 0.0f)))).yz;
            precise float4 fxo_shader_fxo_precise_1344 = mad(asfloat(r0.yyzy), float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxyx, float4(0.0f, -1.0f, -1.0f, 0.0f));
            r0.yz = asuint((fxo_shader_fxo_precise_1344)).yz;
            r2.zw = asuint((trunc(v0.xxxy))).zw;
            precise float4 fxo_shader_fxo_precise_1584 = asfloat(r2.zwzw) + float4(-1.0f, 0.0f, 1.0f, 0.0f);
            r3.xyzw = asuint((fxo_shader_fxo_precise_1584)).xyzw;
            r4.xy = asuint((asfloat(int4(abs(asfloat(r3.xyxx)))))).xy;
            r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r4.xyzw = asuint((g_maskMap.Load(asint(asfloat(r4.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_1921 = mad(asfloat(r4.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.w = asuint((fxo_shader_fxo_precise_1921)).w;
            r0.xyzw = asuint((asfloat(uint4(asfloat(r0.xyzw))))).xyzw;
            r1.z = (r0.wwww & (63u).xxxx).z;
            r2.xy = asuint((float4(r0.yzyy))).xy;
            r0.yz = asuint((min(asfloat(r2.xxwx), asfloat(r3.zzwz)))).yz;
            r3.xy = asuint((asfloat(int4(asfloat(r0.yzyy))))).xy;
            r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r3.xyzw = asuint((g_maskMap.Load(asint(asfloat(r3.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_2453 = mad(asfloat(r3.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_2453)).y;
            r0.y = asuint((asfloat(uint4(asfloat(r0.yyyy))))).y;
            r0.z = (r0.yyyy & (63u).xxxx).z;
            precise float4 fxo_shader_fxo_precise_2677 = asfloat(r2.zwzw) + float4(0.0f, -1.0f, 0.0f, 1.0f);
            r3.xyzw = asuint((fxo_shader_fxo_precise_2677)).xyzw;
            r4.xy = asuint((asfloat(int4(abs(asfloat(r3.xyxx)))))).xy;
            r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r4.xyzw = asuint((g_maskMap.Load(asint(asfloat(r4.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_3014 = mad(asfloat(r4.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_3014)).w;
            r1.w = asuint((asfloat(uint4(asfloat(r1.wwww))))).w;
            r2.x = (r1.wwww & (63u).xxxx).x;
            r2.yz = asuint((min(asfloat(r2.zzyz), asfloat(r3.zzwz)))).yz;
            r3.xy = asuint((asfloat(int4(asfloat(r2.yzyy))))).xy;
            r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r3.xyzw = asuint((g_maskMap.Load(asint(asfloat(r3.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_3498 = mad(asfloat(r3.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r2.y = asuint((fxo_shader_fxo_precise_3498)).y;
            r2.y = asuint((asfloat(uint4(asfloat(r2.yyyy))))).y;
            r2.z = (r2.yyyy & (63u).xxxx).z;
            r2.w = asuint((asfloat((asint(asfloat(r0.zzzz)) != asint(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).w;
            r3.x = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.zzzz) : asfloat(r1.zzzz))).x;
            r3.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.zzzz) : asfloat(r3.xxxx))).x;
            r0.y = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r0.yyyy))))).y;
            r0.y = (r0.yyyy & (63u).xxxx).y;
            r0.y = asuint((asfloat((asint(asfloat(r0.yyyy)) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
            r0.y = (r0.yyyy & r2.wwww).y;
            r0.w = asuint((asfloat((asint(asfloat(r2.zzzz)) != asint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
            r2.w = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.xxxx) : asfloat(r3.xxxx))).w;
            r2.w = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).w;
            r2.w = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.wwww))).w;
            r1.w = asuint((asfloat(asuint(asfloat(r1.wwww)) | asuint(asfloat(r2.yyyy))))).w;
            r1.w = (r1.wwww & (63u).xxxx).w;
            r1.w = asuint((asfloat((asint(asfloat(r1.wwww)) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
            r2.y = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r2.wwww) : asfloat(r3.xxxx))).y;
            r0.w = (r0.wwww & r1.wwww).w;
            r0.w = (r2.yyyy & r0.wwww).w;
            r0.y = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r3.xxxx) : asfloat(r0.wwww))).y;
            r0.w = asuint((asfloat((asint(asfloat(r0.yyyy)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
            precise float4 fxo_shader_fxo_precise_5229 = float4(g_edgeColor.x, g_edgeColor.y, g_edgeColor.z, g_edgeColor.w).xyzw * float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw;
            r3.xyzw = asuint((fxo_shader_fxo_precise_5229)).xyzw;
            r4.xyzw = asuint((asuint(asfloat(r0.wwww)) != 0u ? float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw : asfloat(r3.xyzw))).xyzw;
            r4.xyzw = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r4.xyzw) : float4(0.0f, 0.0f, 0.0f, 0.0f))).xyzw;
            r5.xyzw = asuint((tex2D(g_overlayTextureSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
            if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                r0.w = asuint((asfloat((asint(asfloat(r1.zzzz)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.z = asuint((asfloat((asint(asfloat(r0.zzzz)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).z;
                r0.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r0.wwww))))).z;
                r0.w = asuint((asfloat((asint(asfloat(r2.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.z = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r0.zzzz))))).z;
                r0.w = asuint((asfloat((asint(asfloat(r2.zzzz)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.z = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r0.zzzz))))).z;
                r1.xy = (r0.xxxx & uint4(63u, 128u, 0u, 0u)).xy;
                r0.w = asuint((asfloat((asint(asfloat(r1.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r0.wwww))))).z;
                if (asuint((asfloat(r1.yyyy)).x) != 0u) {
                    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
                        o0.xyzw = (asuint(asfloat(r0.zzzz)) != 0u ? float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw : asfloat(r3.xyzw)).xyzw;
                    }
                    else {
                        r0.x = (r0.xxxx & (64u).xxxx).x;
                        if (asuint((asfloat(r0.xxxx)).x) == 0u) {
                            precise float4 fxo_shader_fxo_precise_7198 = asfloat(r5.yyyy) * float4(g_overlayColor2.x, g_overlayColor2.y, g_overlayColor2.z, g_overlayColor2.w).xyzw;
                            r1.xyzw = asuint((fxo_shader_fxo_precise_7198)).xyzw;
                            precise float4 fxo_shader_fxo_precise_7425 = mad(float4(g_overlayColor1.x, g_overlayColor1.y, g_overlayColor1.z, g_overlayColor1.w).xyzw, asfloat(r5.xxxx), asfloat(r1.xyzw));
                            r1.xyzw = asuint((fxo_shader_fxo_precise_7425)).xyzw;
                            precise float4 fxo_shader_fxo_precise_7674 = asfloat(r1.xyzw) * float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw;
                            r1.xyzw = asuint((fxo_shader_fxo_precise_7674)).xyzw;
                            precise float4 fxo_shader_fxo_precise_7885 = asfloat(r1.xyzw) * float4(g_overlayTint.x, g_overlayTint.y, g_overlayTint.z, g_overlayTint.w).xyzw;
                            o0.xyzw = (fxo_shader_fxo_precise_7885).xyzw;
                        }
                        else {
                            o0.xyzw = (asfloat(r4.xyzw)).xyzw;
                        }
                    }
                }
                else {
                    r1.xyzw = asuint((asuint(asfloat(r0.zzzz)) != 0u ? float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw : asfloat(r3.xyzw))).xyzw;
                    r4.x = asuint(((0.0f).xxxx)).x;
                    o0.xyzw = (asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r1.xyzw) : asfloat(r4.xxxw)).xyzw;
                }
            }
            else {
                o0.xyzw = (asfloat(r4.xyzw)).xyzw;
            }
        }
        else if (fxo_selection0 == 1) {
            uint4 r5 = 0u;

            v0.xyzw = input.sv_position0;

            r0.xy = asuint((asfloat(int4(v0.xyxx)))).xy;
            precise float4 fxo_shader_fxo_precise_49 = (-float4(g_targetSSCenter.x, g_targetSSCenter.y, g_targetSSCenter.z, g_targetSSCenter.w).xyxx) + float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx;
            r1.xy = asuint((fxo_shader_fxo_precise_49)).xy;
            precise float4 fxo_shader_fxo_precise_286 = asfloat(r1.xyxx) + v0.xyxx;
            r1.xy = asuint((fxo_shader_fxo_precise_286)).xy;
            precise float4 fxo_shader_fxo_precise_395 = asfloat(r1.xyxx) / float4(g_overlayTextureSize.x, g_overlayTextureSize.y, g_overlayTextureSize.z, g_overlayTextureSize.w).xyxx;
            r1.xy = asuint((fxo_shader_fxo_precise_395)).xy;
            precise float4 fxo_shader_fxo_precise_604 = asfloat(r1.xyxx) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r1.xy = asuint((fxo_shader_fxo_precise_604)).xy;
            r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r0.xyzw = asuint((g_maskMap.Load(asint(asfloat(r0.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_909 = mad(asfloat(r0.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_909)).x;
            precise float4 fxo_shader_fxo_precise_1035 = (-float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).zzwz) + float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
            r0.yz = asuint((fxo_shader_fxo_precise_1035)).yz;
            r0.yz = asuint((min(asfloat(r0.yyzy), float4(0.0f, 1.0f, 1.0f, 0.0f)))).yz;
            precise float4 fxo_shader_fxo_precise_1344 = mad(asfloat(r0.yyzy), float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxyx, float4(0.0f, -1.0f, -1.0f, 0.0f));
            r0.yz = asuint((fxo_shader_fxo_precise_1344)).yz;
            r2.zw = asuint((trunc(v0.xxxy))).zw;
            precise float4 fxo_shader_fxo_precise_1584 = asfloat(r2.zwzw) + float4(-1.0f, 0.0f, 1.0f, 0.0f);
            r3.xyzw = asuint((fxo_shader_fxo_precise_1584)).xyzw;
            r4.xy = asuint((asfloat(int4(abs(asfloat(r3.xyxx)))))).xy;
            r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r4.xyzw = asuint((g_maskMap.Load(asint(asfloat(r4.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_1921 = mad(asfloat(r4.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.w = asuint((fxo_shader_fxo_precise_1921)).w;
            r0.xyzw = asuint((asfloat(uint4(asfloat(r0.xyzw))))).xyzw;
            r1.z = (r0.wwww & (63u).xxxx).z;
            r2.xy = asuint((float4(r0.yzyy))).xy;
            r0.yz = asuint((min(asfloat(r2.xxwx), asfloat(r3.zzwz)))).yz;
            r3.xy = asuint((asfloat(int4(asfloat(r0.yzyy))))).xy;
            r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r3.xyzw = asuint((g_maskMap.Load(asint(asfloat(r3.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_2453 = mad(asfloat(r3.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_2453)).y;
            r0.y = asuint((asfloat(uint4(asfloat(r0.yyyy))))).y;
            r0.z = (r0.yyyy & (63u).xxxx).z;
            precise float4 fxo_shader_fxo_precise_2677 = asfloat(r2.zwzw) + float4(0.0f, -1.0f, 0.0f, 1.0f);
            r3.xyzw = asuint((fxo_shader_fxo_precise_2677)).xyzw;
            r4.xy = asuint((asfloat(int4(abs(asfloat(r3.xyxx)))))).xy;
            r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r4.xyzw = asuint((g_maskMap.Load(asint(asfloat(r4.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_3014 = mad(asfloat(r4.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_3014)).w;
            r1.w = asuint((asfloat(uint4(asfloat(r1.wwww))))).w;
            r2.x = (r1.wwww & (63u).xxxx).x;
            r2.yz = asuint((min(asfloat(r2.zzyz), asfloat(r3.zzwz)))).yz;
            r3.xy = asuint((asfloat(int4(asfloat(r2.yzyy))))).xy;
            r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r3.xyzw = asuint((g_maskMap.Load(asint(asfloat(r3.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_3498 = mad(asfloat(r3.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r2.y = asuint((fxo_shader_fxo_precise_3498)).y;
            r2.y = asuint((asfloat(uint4(asfloat(r2.yyyy))))).y;
            r2.z = (r2.yyyy & (63u).xxxx).z;
            r2.w = asuint((asfloat((asint(asfloat(r0.zzzz)) != asint(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).w;
            r3.x = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.zzzz) : asfloat(r1.zzzz))).x;
            r3.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.zzzz) : asfloat(r3.xxxx))).x;
            r0.y = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r0.yyyy))))).y;
            r0.y = (r0.yyyy & (63u).xxxx).y;
            r0.y = asuint((asfloat((asint(asfloat(r0.yyyy)) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
            r0.y = (r0.yyyy & r2.wwww).y;
            r0.w = asuint((asfloat((asint(asfloat(r2.zzzz)) != asint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
            r2.w = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.xxxx) : asfloat(r3.xxxx))).w;
            r2.w = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).w;
            r2.w = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.wwww))).w;
            r1.w = asuint((asfloat(asuint(asfloat(r1.wwww)) | asuint(asfloat(r2.yyyy))))).w;
            r1.w = (r1.wwww & (63u).xxxx).w;
            r1.w = asuint((asfloat((asint(asfloat(r1.wwww)) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
            r2.y = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r2.wwww) : asfloat(r3.xxxx))).y;
            r0.w = (r0.wwww & r1.wwww).w;
            r0.w = (r2.yyyy & r0.wwww).w;
            r0.y = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r3.xxxx) : asfloat(r0.wwww))).y;
            r0.w = asuint((asfloat((asint(asfloat(r0.yyyy)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
            precise float4 fxo_shader_fxo_precise_5229 = float4(g_edgeColor.x, g_edgeColor.y, g_edgeColor.z, g_edgeColor.w).xyzw * float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw;
            r3.xyzw = asuint((fxo_shader_fxo_precise_5229)).xyzw;
            r4.xyzw = asuint((asuint(asfloat(r0.wwww)) != 0u ? float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw : asfloat(r3.xyzw))).xyzw;
            r4.xyzw = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r4.xyzw) : float4(0.0f, 0.0f, 0.0f, 0.0f))).xyzw;
            r5.xyzw = asuint((tex2D(g_overlayTextureSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
            if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                r0.w = asuint((asfloat((asint(asfloat(r1.zzzz)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.z = asuint((asfloat((asint(asfloat(r0.zzzz)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).z;
                r0.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r0.wwww))))).z;
                r0.w = asuint((asfloat((asint(asfloat(r2.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.z = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r0.zzzz))))).z;
                r0.w = asuint((asfloat((asint(asfloat(r2.zzzz)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.z = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r0.zzzz))))).z;
                r1.xy = (r0.xxxx & uint4(63u, 128u, 0u, 0u)).xy;
                r0.w = asuint((asfloat((asint(asfloat(r1.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r0.wwww))))).z;
                if (asuint((asfloat(r1.yyyy)).x) != 0u) {
                    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
                        o0.xyzw = (asuint(asfloat(r0.zzzz)) != 0u ? float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw : asfloat(r3.xyzw)).xyzw;
                    }
                    else {
                        r0.x = (r0.xxxx & (64u).xxxx).x;
                        if (asuint((asfloat(r0.xxxx)).x) == 0u) {
                            precise float4 fxo_shader_fxo_precise_7198 = asfloat(r5.yyyy) * float4(g_overlayColor2.x, g_overlayColor2.y, g_overlayColor2.z, g_overlayColor2.w).xyzw;
                            r1.xyzw = asuint((fxo_shader_fxo_precise_7198)).xyzw;
                            precise float4 fxo_shader_fxo_precise_7425 = mad(float4(g_overlayColor1.x, g_overlayColor1.y, g_overlayColor1.z, g_overlayColor1.w).xyzw, asfloat(r5.xxxx), asfloat(r1.xyzw));
                            r1.xyzw = asuint((fxo_shader_fxo_precise_7425)).xyzw;
                            precise float4 fxo_shader_fxo_precise_7674 = asfloat(r1.xyzw) * float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw;
                            r1.xyzw = asuint((fxo_shader_fxo_precise_7674)).xyzw;
                            precise float4 fxo_shader_fxo_precise_7885 = asfloat(r1.xyzw) * float4(g_overlayTint.x, g_overlayTint.y, g_overlayTint.z, g_overlayTint.w).xyzw;
                            o0.xyzw = (fxo_shader_fxo_precise_7885).xyzw;
                        }
                        else {
                            precise float4 fxo_shader_fxo_precise_8137 = float4(g_destructibleOverlayColor1.x, g_destructibleOverlayColor1.y, g_destructibleOverlayColor1.z, g_destructibleOverlayColor1.w).xyzw * float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw;
                            o0.xyzw = (fxo_shader_fxo_precise_8137).xyzw;
                        }
                    }
                }
                else {
                    r1.xyzw = asuint((asuint(asfloat(r0.zzzz)) != 0u ? float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw : asfloat(r3.xyzw))).xyzw;
                    r4.x = asuint(((0.0f).xxxx)).x;
                    o0.xyzw = (asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r1.xyzw) : asfloat(r4.xxxw)).xyzw;
                }
            }
            else {
                o0.xyzw = (asfloat(r4.xyzw)).xyzw;
            }
        }
        else {
            uint4 r5 = 0u;
            uint4 r6 = 0u;

            v0.xyzw = input.sv_position0;

            r0.xy = asuint((asfloat(int4(v0.xyxx)))).xy;
            precise float4 fxo_shader_fxo_precise_49 = (-float4(g_targetSSCenter.x, g_targetSSCenter.y, g_targetSSCenter.z, g_targetSSCenter.w).xyxy) + float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxy;
            r1.xyzw = asuint((fxo_shader_fxo_precise_49)).xyzw;
            precise float4 fxo_shader_fxo_precise_290 = asfloat(r1.xyzw) + v0.xyxy;
            r1.xyzw = asuint((fxo_shader_fxo_precise_290)).xyzw;
            precise float4 fxo_shader_fxo_precise_403 = asfloat(r1.xyzw) / float4(g_overlayTextureSize.x, g_overlayTextureSize.y, g_overlayTextureSize.z, g_overlayTextureSize.w).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_403)).xyzw;
            precise float4 fxo_shader_fxo_precise_616 = asfloat(r1.xyzw) / float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxy;
            r1.xyzw = asuint((fxo_shader_fxo_precise_616)).xyzw;
            r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r0.xyzw = asuint((g_maskMap.Load(asint(asfloat(r0.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_925 = mad(asfloat(r0.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_925)).x;
            precise float4 fxo_shader_fxo_precise_1051 = (-float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).zzwz) + float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
            r0.yz = asuint((fxo_shader_fxo_precise_1051)).yz;
            r0.yz = asuint((min(asfloat(r0.yyzy), float4(0.0f, 1.0f, 1.0f, 0.0f)))).yz;
            precise float4 fxo_shader_fxo_precise_1360 = mad(asfloat(r0.yyzy), float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxyx, float4(0.0f, -1.0f, -1.0f, 0.0f));
            r0.yz = asuint((fxo_shader_fxo_precise_1360)).yz;
            r2.zw = asuint((trunc(v0.xxxy))).zw;
            precise float4 fxo_shader_fxo_precise_1600 = asfloat(r2.zwzw) + float4(-1.0f, 0.0f, 1.0f, 0.0f);
            r3.xyzw = asuint((fxo_shader_fxo_precise_1600)).xyzw;
            r4.xy = asuint((asfloat(int4(abs(asfloat(r3.xyxx)))))).xy;
            r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r4.xyzw = asuint((g_maskMap.Load(asint(asfloat(r4.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_1937 = mad(asfloat(r4.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.w = asuint((fxo_shader_fxo_precise_1937)).w;
            r0.xyzw = asuint((asfloat(uint4(asfloat(r0.xyzw))))).xyzw;
            r3.x = (r0.wwww & (63u).xxxx).x;
            r2.xy = asuint((float4(r0.yzyy))).xy;
            r0.yz = asuint((min(asfloat(r2.xxwx), asfloat(r3.zzwz)))).yz;
            r4.xy = asuint((asfloat(int4(asfloat(r0.yzyy))))).xy;
            r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r4.xyzw = asuint((g_maskMap.Load(asint(asfloat(r4.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_2469 = mad(asfloat(r4.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_2469)).y;
            r0.y = asuint((asfloat(uint4(asfloat(r0.yyyy))))).y;
            r0.z = (r0.yyyy & (63u).xxxx).z;
            precise float4 fxo_shader_fxo_precise_2693 = asfloat(r2.zwzw) + float4(0.0f, -1.0f, 0.0f, 1.0f);
            r4.xyzw = asuint((fxo_shader_fxo_precise_2693)).xyzw;
            r5.xy = asuint((asfloat(int4(abs(asfloat(r4.xyxx)))))).xy;
            r5.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r5.xyzw = asuint((g_maskMap.Load(asint(asfloat(r5.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_3030 = mad(asfloat(r5.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r2.x = asuint((fxo_shader_fxo_precise_3030)).x;
            r2.x = asuint((asfloat(uint4(asfloat(r2.xxxx))))).x;
            r2.yz = asuint((min(asfloat(r2.zzyz), asfloat(r4.zzwz)))).yz;
            r4.xy = asuint((asfloat(int4(asfloat(r2.yzyy))))).xy;
            r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r4.xyzw = asuint((g_maskMap.Load(asint(asfloat(r4.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_3477 = mad(asfloat(r4.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r2.y = asuint((fxo_shader_fxo_precise_3477)).y;
            r2.y = asuint((asfloat(uint4(asfloat(r2.yyyy))))).y;
            r2.zw = (r2.yyyx & uint4(0u, 0u, 63u, 63u)).zw;
            r3.y = asuint((asfloat((asint(asfloat(r0.zzzz)) != asint(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).y;
            r3.z = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.zzzz) : asfloat(r3.xxxx))).z;
            r3.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r3.xxxx) : asfloat(r3.zzzz))).z;
            r0.y = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r0.yyyy))))).y;
            r0.y = (r0.yyyy & (63u).xxxx).y;
            r0.y = asuint((asfloat((asint(asfloat(r0.yyyy)) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
            r0.y = (r0.yyyy & r3.yyyy).y;
            r0.w = asuint((asfloat((asint(asfloat(r2.zzzz)) != asint(asfloat(r2.wwww))) ? 0xffffffffu : 0u))).w;
            r3.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.wwww) : asfloat(r3.zzzz))).y;
            r3.y = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.zzzz) : asfloat(r3.yyyy))).y;
            r3.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.wwww) : asfloat(r3.yyyy))).y;
            r2.x = asuint((asfloat(asuint(asfloat(r2.xxxx)) | asuint(asfloat(r2.yyyy))))).x;
            r2.x = (r2.xxxx & (63u).xxxx).x;
            r2.x = asuint((asfloat((asint(asfloat(r2.xxxx)) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
            r2.y = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r3.yyyy) : asfloat(r3.zzzz))).y;
            r0.w = (r0.wwww & r2.xxxx).w;
            r0.w = (r2.yyyy & r0.wwww).w;
            r0.y = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r3.zzzz) : asfloat(r0.wwww))).y;
            r0.w = asuint((asfloat((asint(asfloat(r0.yyyy)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
            precise float4 fxo_shader_fxo_precise_5223 = float4(g_edgeColor.x, g_edgeColor.y, g_edgeColor.z, g_edgeColor.w).xyzw * float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw;
            r4.xyzw = asuint((fxo_shader_fxo_precise_5223)).xyzw;
            r5.xyzw = asuint((asuint(asfloat(r0.wwww)) != 0u ? float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw : asfloat(r4.xyzw))).xyzw;
            r5.xyzw = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r5.xyzw) : float4(0.0f, 0.0f, 0.0f, 0.0f))).xyzw;
            r6.xyzw = asuint((g_overlayTexture.Sample(SS_FILTER_LINEAR_ADDRESS_WRAP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
            r1.xyzw = asuint((g_destructibleOverlayTexture.Sample(SS_FILTER_LINEAR_ADDRESS_WRAP_shared, asfloat(r1.zwzz).xy).xyzw)).xyzw;
            if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                r0.w = asuint((asfloat((asint(asfloat(r3.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.z = asuint((asfloat((asint(asfloat(r0.zzzz)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).z;
                r0.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r0.wwww))))).z;
                r0.w = asuint((asfloat((asint(asfloat(r2.wwww)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.z = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r0.zzzz))))).z;
                r0.w = asuint((asfloat((asint(asfloat(r2.zzzz)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.z = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r0.zzzz))))).z;
                r1.zw = (r0.xxxx & uint4(0u, 0u, 63u, 128u)).zw;
                r0.w = asuint((asfloat((asint(asfloat(r1.zzzz)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r0.wwww))))).z;
                if (asuint((asfloat(r1.wwww)).x) != 0u) {
                    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
                        o0.xyzw = (asuint(asfloat(r0.zzzz)) != 0u ? float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw : asfloat(r4.xyzw)).xyzw;
                    }
                    else {
                        r0.x = (r0.xxxx & (64u).xxxx).x;
                        if (asuint((asfloat(r0.xxxx)).x) == 0u) {
                            precise float4 fxo_shader_fxo_precise_7353 = asfloat(r6.yyyy) * float4(g_overlayColor2.x, g_overlayColor2.y, g_overlayColor2.z, g_overlayColor2.w).xyzw;
                            r2.xyzw = asuint((fxo_shader_fxo_precise_7353)).xyzw;
                            precise float4 fxo_shader_fxo_precise_7580 = mad(float4(g_overlayColor1.x, g_overlayColor1.y, g_overlayColor1.z, g_overlayColor1.w).xyzw, asfloat(r6.xxxx), asfloat(r2.xyzw));
                            r2.xyzw = asuint((fxo_shader_fxo_precise_7580)).xyzw;
                            precise float4 fxo_shader_fxo_precise_7829 = asfloat(r2.xyzw) * float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw;
                            r2.xyzw = asuint((fxo_shader_fxo_precise_7829)).xyzw;
                            precise float4 fxo_shader_fxo_precise_8040 = asfloat(r2.xyzw) * float4(g_overlayTint.x, g_overlayTint.y, g_overlayTint.z, g_overlayTint.w).xyzw;
                            o0.xyzw = (fxo_shader_fxo_precise_8040).xyzw;
                        }
                        else {
                            precise float4 fxo_shader_fxo_precise_8292 = asfloat(r1.yyyy) * float4(g_destructibleOverlayColor2.x, g_destructibleOverlayColor2.y, g_destructibleOverlayColor2.z, g_destructibleOverlayColor2.w).xyzw;
                            r2.xyzw = asuint((fxo_shader_fxo_precise_8292)).xyzw;
                            precise float4 fxo_shader_fxo_precise_8567 = mad(float4(g_destructibleOverlayColor1.x, g_destructibleOverlayColor1.y, g_destructibleOverlayColor1.z, g_destructibleOverlayColor1.w).xyzw, asfloat(r1.xxxx), asfloat(r2.xyzw));
                            r1.xyzw = asuint((fxo_shader_fxo_precise_8567)).xyzw;
                            precise float4 fxo_shader_fxo_precise_8864 = asfloat(r1.xyzw) * float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw;
                            r1.xyzw = asuint((fxo_shader_fxo_precise_8864)).xyzw;
                            precise float4 fxo_shader_fxo_precise_9075 = asfloat(r1.xyzw) * float4(g_destructibleOverlayTint.x, g_destructibleOverlayTint.y, g_destructibleOverlayTint.z, g_destructibleOverlayTint.w).xyzw;
                            o0.xyzw = (fxo_shader_fxo_precise_9075).xyzw;
                        }
                    }
                }
                else {
                    r1.xyzw = asuint((asuint(asfloat(r0.zzzz)) != 0u ? float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw : asfloat(r4.xyzw))).xyzw;
                    r5.x = asuint(((0.0f).xxxx)).x;
                    o0.xyzw = (asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r1.xyzw) : asfloat(r5.xxxw)).xyzw;
                }
            }
            else {
                o0.xyzw = (asfloat(r5.xyzw)).xyzw;
            }
        }
    }
    if (fxo_selection1 == 0) {
        if (fxo_selection0 == 0) {

            v0.xyzw = input.sv_position0;

            precise float4 fxo_shader_fxo_precise_0 = (-float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).zwzz) + float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
            r0.xy = asuint((min(asfloat(r0.xyxx), float4(1.0f, 1.0f, 0.0f, 0.0f)))).xy;
            precise float4 fxo_shader_fxo_precise_303 = mad(asfloat(r0.xyxx), float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx, float4(-1.0f, -1.0f, 0.0f, 0.0f));
            r0.xy = asuint((fxo_shader_fxo_precise_303)).xy;
            r0.xy = asuint((asfloat(uint4(asfloat(r0.xyxx))))).xy;
            r0.xy = asuint((float4(r0.xyxx))).xy;
            r0.zw = asuint((trunc(v0.xxxy))).zw;
            precise float4 fxo_shader_fxo_precise_638 = asfloat(r0.zwzw) + float4(-1.0f, 0.0f, 1.0f, 0.0f);
            r1.xyzw = asuint((fxo_shader_fxo_precise_638)).xyzw;
            r1.zw = asuint((min(asfloat(r0.xxxw), asfloat(r1.zzzw)))).zw;
            r2.xy = asuint((asfloat(int4(abs(asfloat(r1.xyxx)))))).xy;
            r1.xy = asuint((asfloat(int4(asfloat(r1.zwzz))))).xy;
            r1.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r1.xyzw = asuint((g_maskMap.Load(asint(asfloat(r1.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_1095 = mad(asfloat(r1.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_1095)).x;
            r0.x = asuint((asfloat(uint4(asfloat(r0.xxxx))))).x;
            r1.x = (r0.xxxx & (63u).xxxx).x;
            r2.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r2.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_1455 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r1.y = asuint((fxo_shader_fxo_precise_1455)).y;
            r1.y = asuint((asfloat(uint4(asfloat(r1.yyyy))))).y;
            r1.z = (r1.yyyy & (63u).xxxx).z;
            r0.x = asuint((asfloat(asuint(asfloat(r0.xxxx)) | asuint(asfloat(r1.yyyy))))).x;
            r0.x = (r0.xxxx & (63u).xxxx).x;
            r1.y = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.zzzz))).y;
            r1.y = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.yyyy))).y;
            precise float4 fxo_shader_fxo_precise_1987 = asfloat(r0.zwzw) + float4(0.0f, -1.0f, 0.0f, 1.0f);
            r2.xyzw = asuint((fxo_shader_fxo_precise_1987)).xyzw;
            r0.yz = asuint((min(asfloat(r0.zzyz), asfloat(r2.zzwz)))).yz;
            r2.xy = asuint((asfloat(int4(abs(asfloat(r2.xyxx)))))).xy;
            r3.xy = asuint((asfloat(int4(asfloat(r0.yzyy))))).xy;
            r2.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r2.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_2448 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_2448)).y;
            r0.y = asuint((asfloat(uint4(asfloat(r0.yyyy))))).y;
            r0.z = (r0.yyyy & (63u).xxxx).z;
            r0.w = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.zzzz) : asfloat(r1.yyyy))).w;
            r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r3.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_2901 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_2901)).w;
            r1.w = asuint((asfloat(uint4(asfloat(r1.wwww))))).w;
            r2.x = (r1.wwww & (63u).xxxx).x;
            r0.y = asuint((asfloat(asuint(asfloat(r0.yyyy)) | asuint(asfloat(r1.wwww))))).y;
            r0.y = (r0.yyyy & (63u).xxxx).y;
            r0.xy = asuint((asfloat((asint(asfloat(r0.xyxx)) != asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
            r0.w = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.xxxx) : asfloat(r0.wwww))).w;
            r0.w = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).w;
            r1.w = asuint((asfloat((asint(asfloat(r0.zzzz)) != asint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
            r0.z = asuint((asfloat((asint(asfloat(r0.zzzz)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).z;
            r2.x = asuint((asfloat((asint(asfloat(r2.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).x;
            r0.w = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r0.wwww) : asfloat(r1.yyyy))).w;
            r0.y = (r0.yyyy & r1.wwww).y;
            r0.y = (r0.wwww & r0.yyyy).y;
            r0.w = asuint((asfloat((asint(asfloat(r1.xxxx)) != asint(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).w;
            r1.xz = asuint((asfloat((asint(asfloat(r1.xxzx)) == asint(float4(asfloat(1u), 0.0f, asfloat(1u), 0.0f))) ? 0xffffffffu : 0u))).xz;
            r1.x = asuint((asfloat(asuint(asfloat(r1.xxxx)) | asuint(asfloat(r1.zzzz))))).x;
            r0.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r1.xxxx))))).z;
            r0.z = asuint((asfloat(asuint(asfloat(r2.xxxx)) | asuint(asfloat(r0.zzzz))))).z;
            r0.x = (r0.xxxx & r0.wwww).x;
            r0.x = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r1.yyyy) : asfloat(r0.yyyy))).x;
            r0.y = asuint((asfloat((asint(asfloat(r0.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).y;
            precise float4 fxo_shader_fxo_precise_4728 = float4(g_edgeColor.x, g_edgeColor.y, g_edgeColor.z, g_edgeColor.w).xyzw * float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_4728)).xyzw;
            r2.xyzw = asuint((asuint(asfloat(r0.yyyy)) != 0u ? float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw : asfloat(r1.xyzw))).xyzw;
            r2.xyzw = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r2.xyzw) : float4(0.0f, 0.0f, 0.0f, 0.0f))).xyzw;
            r3.w = asuint((asfloat(r2.wwww))).w;
            r4.xy = asuint((asfloat(int4(v0.xyxx)))).xy;
            r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r4.xyzw = asuint((g_maskMap.Load(asint(asfloat(r4.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_5455 = mad(asfloat(r4.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_5455)).y;
            r0.y = asuint((asfloat(uint4(asfloat(r0.yyyy))))).y;
            r3.yz = (r0.yyyy & uint4(0u, 63u, 128u, 0u)).yz;
            r0.w = asuint((asfloat((asint(asfloat(r3.yyyy)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
            r0.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r0.wwww))))).z;
            r1.xyzw = asuint((asuint(asfloat(r0.zzzz)) != 0u ? float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw : asfloat(r1.xyzw))).xyzw;
            r3.x = asuint(((0.0f).xxxx)).x;
            r4.xyzw = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r1.xyzw) : asfloat(r3.xxxw))).xyzw;
            r1.xyzw = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r1.xyzw) : float4(0.0f, 0.0f, 0.0f, 0.0f))).xyzw;
            r1.xyzw = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r1.xyzw) : asfloat(r4.xyzw))).xyzw;
            o0.xyzw = (asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r1.xyzw) : asfloat(r2.xyzw)).xyzw;
        }
        else if (fxo_selection0 == 1) {
            r1.xyzw = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r1.xyzw) : asfloat(r4.xyzw))).xyzw;
            o0.xyzw = (asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r1.xyzw) : asfloat(r2.xyzw)).xyzw;
        }
    }
    else if (fxo_selection1 == 1) {
        if (fxo_selection0 == 0) {

            v0.xyzw = input.sv_position0;

            precise float4 fxo_shader_fxo_precise_0 = (-float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).zwzz) + float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xyxx;
            r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
            r0.xy = asuint((min(asfloat(r0.xyxx), float4(1.0f, 1.0f, 0.0f, 0.0f)))).xy;
            precise float4 fxo_shader_fxo_precise_303 = mad(asfloat(r0.xyxx), float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx, float4(-1.0f, -1.0f, 0.0f, 0.0f));
            r0.xy = asuint((fxo_shader_fxo_precise_303)).xy;
            r0.xy = asuint((asfloat(uint4(asfloat(r0.xyxx))))).xy;
            r0.xy = asuint((float4(r0.xyxx))).xy;
            r0.zw = asuint((trunc(v0.xxxy))).zw;
            precise float4 fxo_shader_fxo_precise_638 = asfloat(r0.zwzw) + float4(-1.0f, 0.0f, 1.0f, 0.0f);
            r1.xyzw = asuint((fxo_shader_fxo_precise_638)).xyzw;
            r1.zw = asuint((min(asfloat(r0.xxxw), asfloat(r1.zzzw)))).zw;
            r2.xy = asuint((asfloat(int4(abs(asfloat(r1.xyxx)))))).xy;
            r1.xy = asuint((asfloat(int4(asfloat(r1.zwzz))))).xy;
            r1.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r1.xyzw = asuint((g_maskMap.Load(asint(asfloat(r1.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_1095 = mad(asfloat(r1.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_1095)).x;
            r0.x = asuint((asfloat(uint4(asfloat(r0.xxxx))))).x;
            r1.x = (r0.xxxx & (63u).xxxx).x;
            r2.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r2.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_1455 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r1.y = asuint((fxo_shader_fxo_precise_1455)).y;
            r1.y = asuint((asfloat(uint4(asfloat(r1.yyyy))))).y;
            r1.z = (r1.yyyy & (63u).xxxx).z;
            r0.x = asuint((asfloat(asuint(asfloat(r0.xxxx)) | asuint(asfloat(r1.yyyy))))).x;
            r0.x = (r0.xxxx & (63u).xxxx).x;
            r1.y = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.zzzz))).y;
            r1.y = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.yyyy))).y;
            precise float4 fxo_shader_fxo_precise_1987 = asfloat(r0.zwzw) + float4(0.0f, -1.0f, 0.0f, 1.0f);
            r2.xyzw = asuint((fxo_shader_fxo_precise_1987)).xyzw;
            r0.yz = asuint((min(asfloat(r0.zzyz), asfloat(r2.zzwz)))).yz;
            r2.xy = asuint((asfloat(int4(abs(asfloat(r2.xyxx)))))).xy;
            r3.xy = asuint((asfloat(int4(asfloat(r0.yzyy))))).xy;
            r2.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r2.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_2448 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_2448)).y;
            r0.y = asuint((asfloat(uint4(asfloat(r0.yyyy))))).y;
            r0.z = (r0.yyyy & (63u).xxxx).z;
            r0.w = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.zzzz) : asfloat(r1.yyyy))).w;
            r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r2.xyzw = asuint((g_maskMap.Load(asint(asfloat(r3.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_2901 = mad(asfloat(r2.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r1.w = asuint((fxo_shader_fxo_precise_2901)).w;
            r1.w = asuint((asfloat(uint4(asfloat(r1.wwww))))).w;
            r2.x = (r1.wwww & (63u).xxxx).x;
            r0.y = asuint((asfloat(asuint(asfloat(r0.yyyy)) | asuint(asfloat(r1.wwww))))).y;
            r0.y = (r0.yyyy & (63u).xxxx).y;
            r0.xy = asuint((asfloat((asint(asfloat(r0.xyxx)) != asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
            r0.w = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.xxxx) : asfloat(r0.wwww))).w;
            r0.w = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).w;
            r1.w = asuint((asfloat((asint(asfloat(r0.zzzz)) != asint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
            r0.z = asuint((asfloat((asint(asfloat(r0.zzzz)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).z;
            r2.x = asuint((asfloat((asint(asfloat(r2.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).x;
            r0.w = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r0.wwww) : asfloat(r1.yyyy))).w;
            r0.y = (r0.yyyy & r1.wwww).y;
            r0.y = (r0.wwww & r0.yyyy).y;
            r0.w = asuint((asfloat((asint(asfloat(r1.xxxx)) != asint(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).w;
            r1.xz = asuint((asfloat((asint(asfloat(r1.xxzx)) == asint(float4(asfloat(1u), 0.0f, asfloat(1u), 0.0f))) ? 0xffffffffu : 0u))).xz;
            r1.x = asuint((asfloat(asuint(asfloat(r1.xxxx)) | asuint(asfloat(r1.zzzz))))).x;
            r0.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r1.xxxx))))).z;
            r0.z = asuint((asfloat(asuint(asfloat(r2.xxxx)) | asuint(asfloat(r0.zzzz))))).z;
            r0.x = (r0.xxxx & r0.wwww).x;
            r0.x = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r1.yyyy) : asfloat(r0.yyyy))).x;
            r0.y = asuint((asfloat((asint(asfloat(r0.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).y;
            precise float4 fxo_shader_fxo_precise_4728 = float4(g_edgeColor.x, g_edgeColor.y, g_edgeColor.z, g_edgeColor.w).xyzw * float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_4728)).xyzw;
            r2.xyzw = asuint((asuint(asfloat(r0.yyyy)) != 0u ? float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw : asfloat(r1.xyzw))).xyzw;
            r2.xyzw = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r2.xyzw) : float4(0.0f, 0.0f, 0.0f, 0.0f))).xyzw;
            precise float4 fxo_shader_fxo_precise_5229 = float4(g_overlayColor1.x, g_overlayColor1.y, g_overlayColor1.z, g_overlayColor1.w).xyzw * float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w).xyzw;
            r3.xyzw = asuint((fxo_shader_fxo_precise_5229)).xyzw;
            r4.xy = asuint((asfloat(int4(v0.xyxx)))).xy;
            r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r4.xyzw = asuint((g_maskMap.Load(asint(asfloat(r4.xyzw)).xyz).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_5664 = mad(asfloat(r4.xxxx), (255.0f).xxxx, (0.5f).xxxx);
            r0.y = asuint((fxo_shader_fxo_precise_5664)).y;
            r0.y = asuint((asfloat(uint4(asfloat(r0.yyyy))))).y;
            r4.xyz = (r0.yyyy & uint4(63u, 64u, 128u, 0u)).xyz;
            r3.xyzw = asuint((asuint(asfloat(r4.yyyy)) != 0u ? asfloat(r2.xyzw) : asfloat(r3.xyzw))).xyzw;
            r0.w = asuint((asfloat((asint(asfloat(r4.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
            r0.z = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r0.wwww))))).z;
            r1.xyzw = asuint((asuint(asfloat(r0.zzzz)) != 0u ? float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w).xyzw : asfloat(r1.xyzw))).xyzw;
            r3.xyzw = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r1.xyzw) : asfloat(r3.xyzw))).xyzw;
            r4.w = asuint((asfloat(r2.wwww))).w;
            r4.x = asuint(((0.0f).xxxx)).x;
            r1.xyzw = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r1.xyzw) : asfloat(r4.xxxw))).xyzw;
            r1.xyzw = asuint((asuint(asfloat(r4.zzzz)) != 0u ? asfloat(r3.xyzw) : asfloat(r1.xyzw))).xyzw;
            o0.xyzw = (asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r1.xyzw) : asfloat(r2.xyzw)).xyzw;
        }
        else if (fxo_selection0 == 1) {
            r1.xyzw = asuint((asuint(asfloat(r4.zzzz)) != 0u ? asfloat(r1.xyzw) : asfloat(r3.xyzw))).xyzw;
            o0.xyzw = (asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r1.xyzw) : asfloat(r2.xyzw)).xyzw;
        }
    }
    output.sv_target0 = o0.xyzw;
    return output;
}

PS_OUTPUT fxo_entry7(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    float4 fxo_shader_fxo_cb_0[140];
    fxo_shader_fxo_cb_0[0] = float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[1] = float4(g_overlayTextureSize.x, g_overlayTextureSize.y, g_overlayTextureSize.z, g_overlayTextureSize.w);
    fxo_shader_fxo_cb_0[2] = float4(g_overlayTint.x, g_overlayTint.y, g_overlayTint.z, g_overlayTint.w);
    fxo_shader_fxo_cb_0[3] = float4(g_destructibleOverlayTint.x, g_destructibleOverlayTint.y, g_destructibleOverlayTint.z, g_destructibleOverlayTint.w);
    fxo_shader_fxo_cb_0[4] = float4(g_targetSSCenter.x, g_targetSSCenter.y, g_targetSSCenter.z, g_targetSSCenter.w);
    fxo_shader_fxo_cb_0[5] = float4(g_edgeColor.x, g_edgeColor.y, g_edgeColor.z, g_edgeColor.w);
    fxo_shader_fxo_cb_0[6] = float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w);
    fxo_shader_fxo_cb_0[7] = float4(g_overlayColor1.x, g_overlayColor1.y, g_overlayColor1.z, g_overlayColor1.w);
    fxo_shader_fxo_cb_0[8] = float4(g_overlayColor2.x, g_overlayColor2.y, g_overlayColor2.z, g_overlayColor2.w);
    fxo_shader_fxo_cb_0[9] = float4(g_destructibleOverlayColor1.x, g_destructibleOverlayColor1.y, g_destructibleOverlayColor1.z, g_destructibleOverlayColor1.w);
    fxo_shader_fxo_cb_0[10] = float4(g_destructibleOverlayColor2.x, g_destructibleOverlayColor2.y, g_destructibleOverlayColor2.z, g_destructibleOverlayColor2.w);
    fxo_shader_fxo_cb_0[11] = float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w);
    fxo_shader_fxo_cb_0[12] = float4(g_edgeColors[0].x, g_edgeColors[0].y, g_edgeColors[0].z, g_edgeColors[0].w);
    fxo_shader_fxo_cb_0[13] = float4(g_edgeColors[1].x, g_edgeColors[1].y, g_edgeColors[1].z, g_edgeColors[1].w);
    fxo_shader_fxo_cb_0[14] = float4(g_edgeColors[2].x, g_edgeColors[2].y, g_edgeColors[2].z, g_edgeColors[2].w);
    fxo_shader_fxo_cb_0[15] = float4(g_edgeColors[3].x, g_edgeColors[3].y, g_edgeColors[3].z, g_edgeColors[3].w);
    fxo_shader_fxo_cb_0[16] = float4(g_edgeColors[4].x, g_edgeColors[4].y, g_edgeColors[4].z, g_edgeColors[4].w);
    fxo_shader_fxo_cb_0[17] = float4(g_edgeColors[5].x, g_edgeColors[5].y, g_edgeColors[5].z, g_edgeColors[5].w);
    fxo_shader_fxo_cb_0[18] = float4(g_edgeColors[6].x, g_edgeColors[6].y, g_edgeColors[6].z, g_edgeColors[6].w);
    fxo_shader_fxo_cb_0[19] = float4(g_edgeColors[7].x, g_edgeColors[7].y, g_edgeColors[7].z, g_edgeColors[7].w);
    fxo_shader_fxo_cb_0[20] = float4(g_edgeColors[8].x, g_edgeColors[8].y, g_edgeColors[8].z, g_edgeColors[8].w);
    fxo_shader_fxo_cb_0[21] = float4(g_edgeColors[9].x, g_edgeColors[9].y, g_edgeColors[9].z, g_edgeColors[9].w);
    fxo_shader_fxo_cb_0[22] = float4(g_edgeColors[10].x, g_edgeColors[10].y, g_edgeColors[10].z, g_edgeColors[10].w);
    fxo_shader_fxo_cb_0[23] = float4(g_edgeColors[11].x, g_edgeColors[11].y, g_edgeColors[11].z, g_edgeColors[11].w);
    fxo_shader_fxo_cb_0[24] = float4(g_edgeColors[12].x, g_edgeColors[12].y, g_edgeColors[12].z, g_edgeColors[12].w);
    fxo_shader_fxo_cb_0[25] = float4(g_edgeColors[13].x, g_edgeColors[13].y, g_edgeColors[13].z, g_edgeColors[13].w);
    fxo_shader_fxo_cb_0[26] = float4(g_edgeColors[14].x, g_edgeColors[14].y, g_edgeColors[14].z, g_edgeColors[14].w);
    fxo_shader_fxo_cb_0[27] = float4(g_edgeColors[15].x, g_edgeColors[15].y, g_edgeColors[15].z, g_edgeColors[15].w);
    fxo_shader_fxo_cb_0[28] = float4(g_edgeColors[16].x, g_edgeColors[16].y, g_edgeColors[16].z, g_edgeColors[16].w);
    fxo_shader_fxo_cb_0[29] = float4(g_edgeColors[17].x, g_edgeColors[17].y, g_edgeColors[17].z, g_edgeColors[17].w);
    fxo_shader_fxo_cb_0[30] = float4(g_edgeColors[18].x, g_edgeColors[18].y, g_edgeColors[18].z, g_edgeColors[18].w);
    fxo_shader_fxo_cb_0[31] = float4(g_edgeColors[19].x, g_edgeColors[19].y, g_edgeColors[19].z, g_edgeColors[19].w);
    fxo_shader_fxo_cb_0[32] = float4(g_edgeColors[20].x, g_edgeColors[20].y, g_edgeColors[20].z, g_edgeColors[20].w);
    fxo_shader_fxo_cb_0[33] = float4(g_edgeColors[21].x, g_edgeColors[21].y, g_edgeColors[21].z, g_edgeColors[21].w);
    fxo_shader_fxo_cb_0[34] = float4(g_edgeColors[22].x, g_edgeColors[22].y, g_edgeColors[22].z, g_edgeColors[22].w);
    fxo_shader_fxo_cb_0[35] = float4(g_edgeColors[23].x, g_edgeColors[23].y, g_edgeColors[23].z, g_edgeColors[23].w);
    fxo_shader_fxo_cb_0[36] = float4(g_edgeColors[24].x, g_edgeColors[24].y, g_edgeColors[24].z, g_edgeColors[24].w);
    fxo_shader_fxo_cb_0[37] = float4(g_edgeColors[25].x, g_edgeColors[25].y, g_edgeColors[25].z, g_edgeColors[25].w);
    fxo_shader_fxo_cb_0[38] = float4(g_edgeColors[26].x, g_edgeColors[26].y, g_edgeColors[26].z, g_edgeColors[26].w);
    fxo_shader_fxo_cb_0[39] = float4(g_edgeColors[27].x, g_edgeColors[27].y, g_edgeColors[27].z, g_edgeColors[27].w);
    fxo_shader_fxo_cb_0[40] = float4(g_edgeColors[28].x, g_edgeColors[28].y, g_edgeColors[28].z, g_edgeColors[28].w);
    fxo_shader_fxo_cb_0[41] = float4(g_edgeColors[29].x, g_edgeColors[29].y, g_edgeColors[29].z, g_edgeColors[29].w);
    fxo_shader_fxo_cb_0[42] = float4(g_edgeColors[30].x, g_edgeColors[30].y, g_edgeColors[30].z, g_edgeColors[30].w);
    fxo_shader_fxo_cb_0[43] = float4(g_edgeColors[31].x, g_edgeColors[31].y, g_edgeColors[31].z, g_edgeColors[31].w);
    fxo_shader_fxo_cb_0[44] = float4(g_edgeColors[32].x, g_edgeColors[32].y, g_edgeColors[32].z, g_edgeColors[32].w);
    fxo_shader_fxo_cb_0[45] = float4(g_edgeColors[33].x, g_edgeColors[33].y, g_edgeColors[33].z, g_edgeColors[33].w);
    fxo_shader_fxo_cb_0[46] = float4(g_edgeColors[34].x, g_edgeColors[34].y, g_edgeColors[34].z, g_edgeColors[34].w);
    fxo_shader_fxo_cb_0[47] = float4(g_edgeColors[35].x, g_edgeColors[35].y, g_edgeColors[35].z, g_edgeColors[35].w);
    fxo_shader_fxo_cb_0[48] = float4(g_edgeColors[36].x, g_edgeColors[36].y, g_edgeColors[36].z, g_edgeColors[36].w);
    fxo_shader_fxo_cb_0[49] = float4(g_edgeColors[37].x, g_edgeColors[37].y, g_edgeColors[37].z, g_edgeColors[37].w);
    fxo_shader_fxo_cb_0[50] = float4(g_edgeColors[38].x, g_edgeColors[38].y, g_edgeColors[38].z, g_edgeColors[38].w);
    fxo_shader_fxo_cb_0[51] = float4(g_edgeColors[39].x, g_edgeColors[39].y, g_edgeColors[39].z, g_edgeColors[39].w);
    fxo_shader_fxo_cb_0[52] = float4(g_edgeColors[40].x, g_edgeColors[40].y, g_edgeColors[40].z, g_edgeColors[40].w);
    fxo_shader_fxo_cb_0[53] = float4(g_edgeColors[41].x, g_edgeColors[41].y, g_edgeColors[41].z, g_edgeColors[41].w);
    fxo_shader_fxo_cb_0[54] = float4(g_edgeColors[42].x, g_edgeColors[42].y, g_edgeColors[42].z, g_edgeColors[42].w);
    fxo_shader_fxo_cb_0[55] = float4(g_edgeColors[43].x, g_edgeColors[43].y, g_edgeColors[43].z, g_edgeColors[43].w);
    fxo_shader_fxo_cb_0[56] = float4(g_edgeColors[44].x, g_edgeColors[44].y, g_edgeColors[44].z, g_edgeColors[44].w);
    fxo_shader_fxo_cb_0[57] = float4(g_edgeColors[45].x, g_edgeColors[45].y, g_edgeColors[45].z, g_edgeColors[45].w);
    fxo_shader_fxo_cb_0[58] = float4(g_edgeColors[46].x, g_edgeColors[46].y, g_edgeColors[46].z, g_edgeColors[46].w);
    fxo_shader_fxo_cb_0[59] = float4(g_edgeColors[47].x, g_edgeColors[47].y, g_edgeColors[47].z, g_edgeColors[47].w);
    fxo_shader_fxo_cb_0[60] = float4(g_edgeColors[48].x, g_edgeColors[48].y, g_edgeColors[48].z, g_edgeColors[48].w);
    fxo_shader_fxo_cb_0[61] = float4(g_edgeColors[49].x, g_edgeColors[49].y, g_edgeColors[49].z, g_edgeColors[49].w);
    fxo_shader_fxo_cb_0[62] = float4(g_edgeColors[50].x, g_edgeColors[50].y, g_edgeColors[50].z, g_edgeColors[50].w);
    fxo_shader_fxo_cb_0[63] = float4(g_edgeColors[51].x, g_edgeColors[51].y, g_edgeColors[51].z, g_edgeColors[51].w);
    fxo_shader_fxo_cb_0[64] = float4(g_edgeColors[52].x, g_edgeColors[52].y, g_edgeColors[52].z, g_edgeColors[52].w);
    fxo_shader_fxo_cb_0[65] = float4(g_edgeColors[53].x, g_edgeColors[53].y, g_edgeColors[53].z, g_edgeColors[53].w);
    fxo_shader_fxo_cb_0[66] = float4(g_edgeColors[54].x, g_edgeColors[54].y, g_edgeColors[54].z, g_edgeColors[54].w);
    fxo_shader_fxo_cb_0[67] = float4(g_edgeColors[55].x, g_edgeColors[55].y, g_edgeColors[55].z, g_edgeColors[55].w);
    fxo_shader_fxo_cb_0[68] = float4(g_edgeColors[56].x, g_edgeColors[56].y, g_edgeColors[56].z, g_edgeColors[56].w);
    fxo_shader_fxo_cb_0[69] = float4(g_edgeColors[57].x, g_edgeColors[57].y, g_edgeColors[57].z, g_edgeColors[57].w);
    fxo_shader_fxo_cb_0[70] = float4(g_edgeColors[58].x, g_edgeColors[58].y, g_edgeColors[58].z, g_edgeColors[58].w);
    fxo_shader_fxo_cb_0[71] = float4(g_edgeColors[59].x, g_edgeColors[59].y, g_edgeColors[59].z, g_edgeColors[59].w);
    fxo_shader_fxo_cb_0[72] = float4(g_edgeColors[60].x, g_edgeColors[60].y, g_edgeColors[60].z, g_edgeColors[60].w);
    fxo_shader_fxo_cb_0[73] = float4(g_edgeColors[61].x, g_edgeColors[61].y, g_edgeColors[61].z, g_edgeColors[61].w);
    fxo_shader_fxo_cb_0[74] = float4(g_edgeColors[62].x, g_edgeColors[62].y, g_edgeColors[62].z, g_edgeColors[62].w);
    fxo_shader_fxo_cb_0[75] = float4(g_edgeColors[63].x, g_edgeColors[63].y, g_edgeColors[63].z, g_edgeColors[63].w);
    fxo_shader_fxo_cb_0[76] = float4(g_fillColors[0].x, g_fillColors[0].y, g_fillColors[0].z, g_fillColors[0].w);
    fxo_shader_fxo_cb_0[77] = float4(g_fillColors[1].x, g_fillColors[1].y, g_fillColors[1].z, g_fillColors[1].w);
    fxo_shader_fxo_cb_0[78] = float4(g_fillColors[2].x, g_fillColors[2].y, g_fillColors[2].z, g_fillColors[2].w);
    fxo_shader_fxo_cb_0[79] = float4(g_fillColors[3].x, g_fillColors[3].y, g_fillColors[3].z, g_fillColors[3].w);
    fxo_shader_fxo_cb_0[80] = float4(g_fillColors[4].x, g_fillColors[4].y, g_fillColors[4].z, g_fillColors[4].w);
    fxo_shader_fxo_cb_0[81] = float4(g_fillColors[5].x, g_fillColors[5].y, g_fillColors[5].z, g_fillColors[5].w);
    fxo_shader_fxo_cb_0[82] = float4(g_fillColors[6].x, g_fillColors[6].y, g_fillColors[6].z, g_fillColors[6].w);
    fxo_shader_fxo_cb_0[83] = float4(g_fillColors[7].x, g_fillColors[7].y, g_fillColors[7].z, g_fillColors[7].w);
    fxo_shader_fxo_cb_0[84] = float4(g_fillColors[8].x, g_fillColors[8].y, g_fillColors[8].z, g_fillColors[8].w);
    fxo_shader_fxo_cb_0[85] = float4(g_fillColors[9].x, g_fillColors[9].y, g_fillColors[9].z, g_fillColors[9].w);
    fxo_shader_fxo_cb_0[86] = float4(g_fillColors[10].x, g_fillColors[10].y, g_fillColors[10].z, g_fillColors[10].w);
    fxo_shader_fxo_cb_0[87] = float4(g_fillColors[11].x, g_fillColors[11].y, g_fillColors[11].z, g_fillColors[11].w);
    fxo_shader_fxo_cb_0[88] = float4(g_fillColors[12].x, g_fillColors[12].y, g_fillColors[12].z, g_fillColors[12].w);
    fxo_shader_fxo_cb_0[89] = float4(g_fillColors[13].x, g_fillColors[13].y, g_fillColors[13].z, g_fillColors[13].w);
    fxo_shader_fxo_cb_0[90] = float4(g_fillColors[14].x, g_fillColors[14].y, g_fillColors[14].z, g_fillColors[14].w);
    fxo_shader_fxo_cb_0[91] = float4(g_fillColors[15].x, g_fillColors[15].y, g_fillColors[15].z, g_fillColors[15].w);
    fxo_shader_fxo_cb_0[92] = float4(g_fillColors[16].x, g_fillColors[16].y, g_fillColors[16].z, g_fillColors[16].w);
    fxo_shader_fxo_cb_0[93] = float4(g_fillColors[17].x, g_fillColors[17].y, g_fillColors[17].z, g_fillColors[17].w);
    fxo_shader_fxo_cb_0[94] = float4(g_fillColors[18].x, g_fillColors[18].y, g_fillColors[18].z, g_fillColors[18].w);
    fxo_shader_fxo_cb_0[95] = float4(g_fillColors[19].x, g_fillColors[19].y, g_fillColors[19].z, g_fillColors[19].w);
    fxo_shader_fxo_cb_0[96] = float4(g_fillColors[20].x, g_fillColors[20].y, g_fillColors[20].z, g_fillColors[20].w);
    fxo_shader_fxo_cb_0[97] = float4(g_fillColors[21].x, g_fillColors[21].y, g_fillColors[21].z, g_fillColors[21].w);
    fxo_shader_fxo_cb_0[98] = float4(g_fillColors[22].x, g_fillColors[22].y, g_fillColors[22].z, g_fillColors[22].w);
    fxo_shader_fxo_cb_0[99] = float4(g_fillColors[23].x, g_fillColors[23].y, g_fillColors[23].z, g_fillColors[23].w);
    fxo_shader_fxo_cb_0[100] = float4(g_fillColors[24].x, g_fillColors[24].y, g_fillColors[24].z, g_fillColors[24].w);
    fxo_shader_fxo_cb_0[101] = float4(g_fillColors[25].x, g_fillColors[25].y, g_fillColors[25].z, g_fillColors[25].w);
    fxo_shader_fxo_cb_0[102] = float4(g_fillColors[26].x, g_fillColors[26].y, g_fillColors[26].z, g_fillColors[26].w);
    fxo_shader_fxo_cb_0[103] = float4(g_fillColors[27].x, g_fillColors[27].y, g_fillColors[27].z, g_fillColors[27].w);
    fxo_shader_fxo_cb_0[104] = float4(g_fillColors[28].x, g_fillColors[28].y, g_fillColors[28].z, g_fillColors[28].w);
    fxo_shader_fxo_cb_0[105] = float4(g_fillColors[29].x, g_fillColors[29].y, g_fillColors[29].z, g_fillColors[29].w);
    fxo_shader_fxo_cb_0[106] = float4(g_fillColors[30].x, g_fillColors[30].y, g_fillColors[30].z, g_fillColors[30].w);
    fxo_shader_fxo_cb_0[107] = float4(g_fillColors[31].x, g_fillColors[31].y, g_fillColors[31].z, g_fillColors[31].w);
    fxo_shader_fxo_cb_0[108] = float4(g_fillColors[32].x, g_fillColors[32].y, g_fillColors[32].z, g_fillColors[32].w);
    fxo_shader_fxo_cb_0[109] = float4(g_fillColors[33].x, g_fillColors[33].y, g_fillColors[33].z, g_fillColors[33].w);
    fxo_shader_fxo_cb_0[110] = float4(g_fillColors[34].x, g_fillColors[34].y, g_fillColors[34].z, g_fillColors[34].w);
    fxo_shader_fxo_cb_0[111] = float4(g_fillColors[35].x, g_fillColors[35].y, g_fillColors[35].z, g_fillColors[35].w);
    fxo_shader_fxo_cb_0[112] = float4(g_fillColors[36].x, g_fillColors[36].y, g_fillColors[36].z, g_fillColors[36].w);
    fxo_shader_fxo_cb_0[113] = float4(g_fillColors[37].x, g_fillColors[37].y, g_fillColors[37].z, g_fillColors[37].w);
    fxo_shader_fxo_cb_0[114] = float4(g_fillColors[38].x, g_fillColors[38].y, g_fillColors[38].z, g_fillColors[38].w);
    fxo_shader_fxo_cb_0[115] = float4(g_fillColors[39].x, g_fillColors[39].y, g_fillColors[39].z, g_fillColors[39].w);
    fxo_shader_fxo_cb_0[116] = float4(g_fillColors[40].x, g_fillColors[40].y, g_fillColors[40].z, g_fillColors[40].w);
    fxo_shader_fxo_cb_0[117] = float4(g_fillColors[41].x, g_fillColors[41].y, g_fillColors[41].z, g_fillColors[41].w);
    fxo_shader_fxo_cb_0[118] = float4(g_fillColors[42].x, g_fillColors[42].y, g_fillColors[42].z, g_fillColors[42].w);
    fxo_shader_fxo_cb_0[119] = float4(g_fillColors[43].x, g_fillColors[43].y, g_fillColors[43].z, g_fillColors[43].w);
    fxo_shader_fxo_cb_0[120] = float4(g_fillColors[44].x, g_fillColors[44].y, g_fillColors[44].z, g_fillColors[44].w);
    fxo_shader_fxo_cb_0[121] = float4(g_fillColors[45].x, g_fillColors[45].y, g_fillColors[45].z, g_fillColors[45].w);
    fxo_shader_fxo_cb_0[122] = float4(g_fillColors[46].x, g_fillColors[46].y, g_fillColors[46].z, g_fillColors[46].w);
    fxo_shader_fxo_cb_0[123] = float4(g_fillColors[47].x, g_fillColors[47].y, g_fillColors[47].z, g_fillColors[47].w);
    fxo_shader_fxo_cb_0[124] = float4(g_fillColors[48].x, g_fillColors[48].y, g_fillColors[48].z, g_fillColors[48].w);
    fxo_shader_fxo_cb_0[125] = float4(g_fillColors[49].x, g_fillColors[49].y, g_fillColors[49].z, g_fillColors[49].w);
    fxo_shader_fxo_cb_0[126] = float4(g_fillColors[50].x, g_fillColors[50].y, g_fillColors[50].z, g_fillColors[50].w);
    fxo_shader_fxo_cb_0[127] = float4(g_fillColors[51].x, g_fillColors[51].y, g_fillColors[51].z, g_fillColors[51].w);
    fxo_shader_fxo_cb_0[128] = float4(g_fillColors[52].x, g_fillColors[52].y, g_fillColors[52].z, g_fillColors[52].w);
    fxo_shader_fxo_cb_0[129] = float4(g_fillColors[53].x, g_fillColors[53].y, g_fillColors[53].z, g_fillColors[53].w);
    fxo_shader_fxo_cb_0[130] = float4(g_fillColors[54].x, g_fillColors[54].y, g_fillColors[54].z, g_fillColors[54].w);
    fxo_shader_fxo_cb_0[131] = float4(g_fillColors[55].x, g_fillColors[55].y, g_fillColors[55].z, g_fillColors[55].w);
    fxo_shader_fxo_cb_0[132] = float4(g_fillColors[56].x, g_fillColors[56].y, g_fillColors[56].z, g_fillColors[56].w);
    fxo_shader_fxo_cb_0[133] = float4(g_fillColors[57].x, g_fillColors[57].y, g_fillColors[57].z, g_fillColors[57].w);
    fxo_shader_fxo_cb_0[134] = float4(g_fillColors[58].x, g_fillColors[58].y, g_fillColors[58].z, g_fillColors[58].w);
    fxo_shader_fxo_cb_0[135] = float4(g_fillColors[59].x, g_fillColors[59].y, g_fillColors[59].z, g_fillColors[59].w);
    fxo_shader_fxo_cb_0[136] = float4(g_fillColors[60].x, g_fillColors[60].y, g_fillColors[60].z, g_fillColors[60].w);
    fxo_shader_fxo_cb_0[137] = float4(g_fillColors[61].x, g_fillColors[61].y, g_fillColors[61].z, g_fillColors[61].w);
    fxo_shader_fxo_cb_0[138] = float4(g_fillColors[62].x, g_fillColors[62].y, g_fillColors[62].z, g_fillColors[62].w);
    fxo_shader_fxo_cb_0[139] = float4(g_fillColors[63].x, g_fillColors[63].y, g_fillColors[63].z, g_fillColors[63].w);

    v0.xyzw = input.sv_position0;

    r0.xy = asuint((asfloat(int4(v0.xyxx)))).xy;
    r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r0.xyzw = asuint((g_maskMap.Load(asint(asfloat(r0.xyzw)).xyz).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_181 = mad(asfloat(r0.xxxx), (255.0f).xxxx, (0.5f).xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_181)).x;
    precise float4 fxo_shader_fxo_precise_307 = (-float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).zzwz) + float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
    r0.yz = asuint((fxo_shader_fxo_precise_307)).yz;
    r0.yz = asuint((min(asfloat(r0.yyzy), float4(0.0f, 1.0f, 1.0f, 0.0f)))).yz;
    precise float4 fxo_shader_fxo_precise_614 = mad(asfloat(r0.yyzy), float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxyx, float4(0.0f, -1.0f, -1.0f, 0.0f));
    r0.yz = asuint((fxo_shader_fxo_precise_614)).yz;
    r1.zw = asuint((trunc(v0.xxxy))).zw;
    precise float4 fxo_shader_fxo_precise_852 = asfloat(r1.zwzw) + float4(-1.0f, 0.0f, 1.0f, 0.0f);
    r2.xyzw = asuint((fxo_shader_fxo_precise_852)).xyzw;
    r3.xy = asuint((asfloat(int4(abs(asfloat(r2.xyxx)))))).xy;
    r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r3.xyzw = asuint((g_maskMap.Load(asint(asfloat(r3.xyzw)).xyz).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_1187 = mad(asfloat(r3.xxxx), (255.0f).xxxx, (0.5f).xxxx);
    r0.w = asuint((fxo_shader_fxo_precise_1187)).w;
    r0.xyzw = asuint((asfloat(uint4(asfloat(r0.xyzw))))).xyzw;
    r2.x = (r0.wwww & (63u).xxxx).x;
    r1.xy = asuint((float4(r0.yzyy))).xy;
    r0.yz = asuint((min(asfloat(r1.xxwx), asfloat(r2.zzwz)))).yz;
    r3.xy = asuint((asfloat(int4(asfloat(r0.yzyy))))).xy;
    r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r3.xyzw = asuint((g_maskMap.Load(asint(asfloat(r3.xyzw)).xyz).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_1719 = mad(asfloat(r3.xxxx), (255.0f).xxxx, (0.5f).xxxx);
    r0.y = asuint((fxo_shader_fxo_precise_1719)).y;
    r0.y = asuint((asfloat(uint4(asfloat(r0.yyyy))))).y;
    r0.z = (r0.yyyy & (63u).xxxx).z;
    precise float4 fxo_shader_fxo_precise_1943 = asfloat(r1.zwzw) + float4(0.0f, -1.0f, 0.0f, 1.0f);
    r3.xyzw = asuint((fxo_shader_fxo_precise_1943)).xyzw;
    r4.xy = asuint((asfloat(int4(abs(asfloat(r3.xyxx)))))).xy;
    r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r4.xyzw = asuint((g_maskMap.Load(asint(asfloat(r4.xyzw)).xyz).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_2280 = mad(asfloat(r4.xxxx), (255.0f).xxxx, (0.5f).xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_2280)).x;
    r1.x = asuint((asfloat(uint4(asfloat(r1.xxxx))))).x;
    r1.yz = asuint((min(asfloat(r1.zzyz), asfloat(r3.zzwz)))).yz;
    r3.xy = asuint((asfloat(int4(asfloat(r1.yzyy))))).xy;
    r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r3.xyzw = asuint((g_maskMap.Load(asint(asfloat(r3.xyzw)).xyz).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_2727 = mad(asfloat(r3.xxxx), (255.0f).xxxx, (0.5f).xxxx);
    r1.y = asuint((fxo_shader_fxo_precise_2727)).y;
    r1.y = asuint((asfloat(uint4(asfloat(r1.yyyy))))).y;
    r1.zw = (r1.yyyx & uint4(0u, 0u, 63u, 63u)).zw;
    r2.y = asuint((asfloat((asint(asfloat(r0.zzzz)) != asint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).y;
    r0.z = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.zzzz) : asfloat(r2.xxxx))).z;
    r0.z = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.xxxx) : asfloat(r0.zzzz))).z;
    r0.y = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r0.yyyy))))).y;
    r0.y = (r0.yyyy & (63u).xxxx).y;
    r0.y = asuint((asfloat((asint(asfloat(r0.yyyy)) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
    r0.y = (r0.yyyy & r2.yyyy).y;
    r0.w = asuint((asfloat((asint(asfloat(r1.zzzz)) != asint(asfloat(r1.wwww))) ? 0xffffffffu : 0u))).w;
    r2.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.wwww) : asfloat(r0.zzzz))).x;
    r1.z = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.zzzz) : asfloat(r2.xxxx))).z;
    r1.z = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.wwww) : asfloat(r1.zzzz))).z;
    r1.x = asuint((asfloat(asuint(asfloat(r1.xxxx)) | asuint(asfloat(r1.yyyy))))).x;
    r1.x = (r1.xxxx & (63u).xxxx).x;
    r1.x = asuint((asfloat((asint(asfloat(r1.xxxx)) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
    r1.y = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.zzzz) : asfloat(r0.zzzz))).y;
    r0.w = (r0.wwww & r1.xxxx).w;
    r0.w = (r1.yyyy & r0.wwww).w;
    r0.y = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).y;
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        r0.z = (r0.xxxx & (128u).xxxx).z;
        if (asuint((asfloat(r0.zzzz)).x) != 0u) {
            if (asuint((asfloat(r0.yyyy)).x) != 0u) {
                r0.z = (r0.xxxx & (63u).xxxx).z;
                o0.xyzw = (fxo_shader_fxo_cb_0[(12 + asuint((asfloat(r0.zzzz)).x))].xyzw).xyzw;
            }
            else {
                r0.z = (r0.xxxx & (63u).xxxx).z;
                o0.xyzw = (fxo_shader_fxo_cb_0[(76 + asuint((asfloat(r0.zzzz)).x))].xyzw).xyzw;
            }
        }
        else {
            r0.x = (r0.xxxx & (63u).xxxx).x;
            r1.x = asuint(((0.0f).xxxx)).x;
            r1.w = asuint((fxo_shader_fxo_cb_0[(12 + asuint((asfloat(r0.yyyy)).x))].wwww)).w;
            o0.xyzw = (asuint(asfloat(r0.yyyy)) != 0u ? fxo_shader_fxo_cb_0[(12 + asuint((asfloat(r0.xxxx)).x))].xyzw : asfloat(r1.xxxw)).xyzw;
        }
    }
    else {
        o0.xyzw = (fxo_shader_fxo_cb_0[(12 + asuint((asfloat(r0.yyyy)).x))].xyzw).xyzw;
    }
    output.sv_target0 = o0.xyzw;
    return output;
}

PS_OUTPUT fxo_entry8(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    float4 fxo_shader_fxo_cb_0[140];
    fxo_shader_fxo_cb_0[0] = float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, 0.0f, 0.0f);
    fxo_shader_fxo_cb_0[1] = float4(g_overlayTextureSize.x, g_overlayTextureSize.y, g_overlayTextureSize.z, g_overlayTextureSize.w);
    fxo_shader_fxo_cb_0[2] = float4(g_overlayTint.x, g_overlayTint.y, g_overlayTint.z, g_overlayTint.w);
    fxo_shader_fxo_cb_0[3] = float4(g_destructibleOverlayTint.x, g_destructibleOverlayTint.y, g_destructibleOverlayTint.z, g_destructibleOverlayTint.w);
    fxo_shader_fxo_cb_0[4] = float4(g_targetSSCenter.x, g_targetSSCenter.y, g_targetSSCenter.z, g_targetSSCenter.w);
    fxo_shader_fxo_cb_0[5] = float4(g_edgeColor.x, g_edgeColor.y, g_edgeColor.z, g_edgeColor.w);
    fxo_shader_fxo_cb_0[6] = float4(g_selfColor.x, g_selfColor.y, g_selfColor.z, g_selfColor.w);
    fxo_shader_fxo_cb_0[7] = float4(g_overlayColor1.x, g_overlayColor1.y, g_overlayColor1.z, g_overlayColor1.w);
    fxo_shader_fxo_cb_0[8] = float4(g_overlayColor2.x, g_overlayColor2.y, g_overlayColor2.z, g_overlayColor2.w);
    fxo_shader_fxo_cb_0[9] = float4(g_destructibleOverlayColor1.x, g_destructibleOverlayColor1.y, g_destructibleOverlayColor1.z, g_destructibleOverlayColor1.w);
    fxo_shader_fxo_cb_0[10] = float4(g_destructibleOverlayColor2.x, g_destructibleOverlayColor2.y, g_destructibleOverlayColor2.z, g_destructibleOverlayColor2.w);
    fxo_shader_fxo_cb_0[11] = float4(g_fadeColor.x, g_fadeColor.y, g_fadeColor.z, g_fadeColor.w);
    fxo_shader_fxo_cb_0[12] = float4(g_edgeColors[0].x, g_edgeColors[0].y, g_edgeColors[0].z, g_edgeColors[0].w);
    fxo_shader_fxo_cb_0[13] = float4(g_edgeColors[1].x, g_edgeColors[1].y, g_edgeColors[1].z, g_edgeColors[1].w);
    fxo_shader_fxo_cb_0[14] = float4(g_edgeColors[2].x, g_edgeColors[2].y, g_edgeColors[2].z, g_edgeColors[2].w);
    fxo_shader_fxo_cb_0[15] = float4(g_edgeColors[3].x, g_edgeColors[3].y, g_edgeColors[3].z, g_edgeColors[3].w);
    fxo_shader_fxo_cb_0[16] = float4(g_edgeColors[4].x, g_edgeColors[4].y, g_edgeColors[4].z, g_edgeColors[4].w);
    fxo_shader_fxo_cb_0[17] = float4(g_edgeColors[5].x, g_edgeColors[5].y, g_edgeColors[5].z, g_edgeColors[5].w);
    fxo_shader_fxo_cb_0[18] = float4(g_edgeColors[6].x, g_edgeColors[6].y, g_edgeColors[6].z, g_edgeColors[6].w);
    fxo_shader_fxo_cb_0[19] = float4(g_edgeColors[7].x, g_edgeColors[7].y, g_edgeColors[7].z, g_edgeColors[7].w);
    fxo_shader_fxo_cb_0[20] = float4(g_edgeColors[8].x, g_edgeColors[8].y, g_edgeColors[8].z, g_edgeColors[8].w);
    fxo_shader_fxo_cb_0[21] = float4(g_edgeColors[9].x, g_edgeColors[9].y, g_edgeColors[9].z, g_edgeColors[9].w);
    fxo_shader_fxo_cb_0[22] = float4(g_edgeColors[10].x, g_edgeColors[10].y, g_edgeColors[10].z, g_edgeColors[10].w);
    fxo_shader_fxo_cb_0[23] = float4(g_edgeColors[11].x, g_edgeColors[11].y, g_edgeColors[11].z, g_edgeColors[11].w);
    fxo_shader_fxo_cb_0[24] = float4(g_edgeColors[12].x, g_edgeColors[12].y, g_edgeColors[12].z, g_edgeColors[12].w);
    fxo_shader_fxo_cb_0[25] = float4(g_edgeColors[13].x, g_edgeColors[13].y, g_edgeColors[13].z, g_edgeColors[13].w);
    fxo_shader_fxo_cb_0[26] = float4(g_edgeColors[14].x, g_edgeColors[14].y, g_edgeColors[14].z, g_edgeColors[14].w);
    fxo_shader_fxo_cb_0[27] = float4(g_edgeColors[15].x, g_edgeColors[15].y, g_edgeColors[15].z, g_edgeColors[15].w);
    fxo_shader_fxo_cb_0[28] = float4(g_edgeColors[16].x, g_edgeColors[16].y, g_edgeColors[16].z, g_edgeColors[16].w);
    fxo_shader_fxo_cb_0[29] = float4(g_edgeColors[17].x, g_edgeColors[17].y, g_edgeColors[17].z, g_edgeColors[17].w);
    fxo_shader_fxo_cb_0[30] = float4(g_edgeColors[18].x, g_edgeColors[18].y, g_edgeColors[18].z, g_edgeColors[18].w);
    fxo_shader_fxo_cb_0[31] = float4(g_edgeColors[19].x, g_edgeColors[19].y, g_edgeColors[19].z, g_edgeColors[19].w);
    fxo_shader_fxo_cb_0[32] = float4(g_edgeColors[20].x, g_edgeColors[20].y, g_edgeColors[20].z, g_edgeColors[20].w);
    fxo_shader_fxo_cb_0[33] = float4(g_edgeColors[21].x, g_edgeColors[21].y, g_edgeColors[21].z, g_edgeColors[21].w);
    fxo_shader_fxo_cb_0[34] = float4(g_edgeColors[22].x, g_edgeColors[22].y, g_edgeColors[22].z, g_edgeColors[22].w);
    fxo_shader_fxo_cb_0[35] = float4(g_edgeColors[23].x, g_edgeColors[23].y, g_edgeColors[23].z, g_edgeColors[23].w);
    fxo_shader_fxo_cb_0[36] = float4(g_edgeColors[24].x, g_edgeColors[24].y, g_edgeColors[24].z, g_edgeColors[24].w);
    fxo_shader_fxo_cb_0[37] = float4(g_edgeColors[25].x, g_edgeColors[25].y, g_edgeColors[25].z, g_edgeColors[25].w);
    fxo_shader_fxo_cb_0[38] = float4(g_edgeColors[26].x, g_edgeColors[26].y, g_edgeColors[26].z, g_edgeColors[26].w);
    fxo_shader_fxo_cb_0[39] = float4(g_edgeColors[27].x, g_edgeColors[27].y, g_edgeColors[27].z, g_edgeColors[27].w);
    fxo_shader_fxo_cb_0[40] = float4(g_edgeColors[28].x, g_edgeColors[28].y, g_edgeColors[28].z, g_edgeColors[28].w);
    fxo_shader_fxo_cb_0[41] = float4(g_edgeColors[29].x, g_edgeColors[29].y, g_edgeColors[29].z, g_edgeColors[29].w);
    fxo_shader_fxo_cb_0[42] = float4(g_edgeColors[30].x, g_edgeColors[30].y, g_edgeColors[30].z, g_edgeColors[30].w);
    fxo_shader_fxo_cb_0[43] = float4(g_edgeColors[31].x, g_edgeColors[31].y, g_edgeColors[31].z, g_edgeColors[31].w);
    fxo_shader_fxo_cb_0[44] = float4(g_edgeColors[32].x, g_edgeColors[32].y, g_edgeColors[32].z, g_edgeColors[32].w);
    fxo_shader_fxo_cb_0[45] = float4(g_edgeColors[33].x, g_edgeColors[33].y, g_edgeColors[33].z, g_edgeColors[33].w);
    fxo_shader_fxo_cb_0[46] = float4(g_edgeColors[34].x, g_edgeColors[34].y, g_edgeColors[34].z, g_edgeColors[34].w);
    fxo_shader_fxo_cb_0[47] = float4(g_edgeColors[35].x, g_edgeColors[35].y, g_edgeColors[35].z, g_edgeColors[35].w);
    fxo_shader_fxo_cb_0[48] = float4(g_edgeColors[36].x, g_edgeColors[36].y, g_edgeColors[36].z, g_edgeColors[36].w);
    fxo_shader_fxo_cb_0[49] = float4(g_edgeColors[37].x, g_edgeColors[37].y, g_edgeColors[37].z, g_edgeColors[37].w);
    fxo_shader_fxo_cb_0[50] = float4(g_edgeColors[38].x, g_edgeColors[38].y, g_edgeColors[38].z, g_edgeColors[38].w);
    fxo_shader_fxo_cb_0[51] = float4(g_edgeColors[39].x, g_edgeColors[39].y, g_edgeColors[39].z, g_edgeColors[39].w);
    fxo_shader_fxo_cb_0[52] = float4(g_edgeColors[40].x, g_edgeColors[40].y, g_edgeColors[40].z, g_edgeColors[40].w);
    fxo_shader_fxo_cb_0[53] = float4(g_edgeColors[41].x, g_edgeColors[41].y, g_edgeColors[41].z, g_edgeColors[41].w);
    fxo_shader_fxo_cb_0[54] = float4(g_edgeColors[42].x, g_edgeColors[42].y, g_edgeColors[42].z, g_edgeColors[42].w);
    fxo_shader_fxo_cb_0[55] = float4(g_edgeColors[43].x, g_edgeColors[43].y, g_edgeColors[43].z, g_edgeColors[43].w);
    fxo_shader_fxo_cb_0[56] = float4(g_edgeColors[44].x, g_edgeColors[44].y, g_edgeColors[44].z, g_edgeColors[44].w);
    fxo_shader_fxo_cb_0[57] = float4(g_edgeColors[45].x, g_edgeColors[45].y, g_edgeColors[45].z, g_edgeColors[45].w);
    fxo_shader_fxo_cb_0[58] = float4(g_edgeColors[46].x, g_edgeColors[46].y, g_edgeColors[46].z, g_edgeColors[46].w);
    fxo_shader_fxo_cb_0[59] = float4(g_edgeColors[47].x, g_edgeColors[47].y, g_edgeColors[47].z, g_edgeColors[47].w);
    fxo_shader_fxo_cb_0[60] = float4(g_edgeColors[48].x, g_edgeColors[48].y, g_edgeColors[48].z, g_edgeColors[48].w);
    fxo_shader_fxo_cb_0[61] = float4(g_edgeColors[49].x, g_edgeColors[49].y, g_edgeColors[49].z, g_edgeColors[49].w);
    fxo_shader_fxo_cb_0[62] = float4(g_edgeColors[50].x, g_edgeColors[50].y, g_edgeColors[50].z, g_edgeColors[50].w);
    fxo_shader_fxo_cb_0[63] = float4(g_edgeColors[51].x, g_edgeColors[51].y, g_edgeColors[51].z, g_edgeColors[51].w);
    fxo_shader_fxo_cb_0[64] = float4(g_edgeColors[52].x, g_edgeColors[52].y, g_edgeColors[52].z, g_edgeColors[52].w);
    fxo_shader_fxo_cb_0[65] = float4(g_edgeColors[53].x, g_edgeColors[53].y, g_edgeColors[53].z, g_edgeColors[53].w);
    fxo_shader_fxo_cb_0[66] = float4(g_edgeColors[54].x, g_edgeColors[54].y, g_edgeColors[54].z, g_edgeColors[54].w);
    fxo_shader_fxo_cb_0[67] = float4(g_edgeColors[55].x, g_edgeColors[55].y, g_edgeColors[55].z, g_edgeColors[55].w);
    fxo_shader_fxo_cb_0[68] = float4(g_edgeColors[56].x, g_edgeColors[56].y, g_edgeColors[56].z, g_edgeColors[56].w);
    fxo_shader_fxo_cb_0[69] = float4(g_edgeColors[57].x, g_edgeColors[57].y, g_edgeColors[57].z, g_edgeColors[57].w);
    fxo_shader_fxo_cb_0[70] = float4(g_edgeColors[58].x, g_edgeColors[58].y, g_edgeColors[58].z, g_edgeColors[58].w);
    fxo_shader_fxo_cb_0[71] = float4(g_edgeColors[59].x, g_edgeColors[59].y, g_edgeColors[59].z, g_edgeColors[59].w);
    fxo_shader_fxo_cb_0[72] = float4(g_edgeColors[60].x, g_edgeColors[60].y, g_edgeColors[60].z, g_edgeColors[60].w);
    fxo_shader_fxo_cb_0[73] = float4(g_edgeColors[61].x, g_edgeColors[61].y, g_edgeColors[61].z, g_edgeColors[61].w);
    fxo_shader_fxo_cb_0[74] = float4(g_edgeColors[62].x, g_edgeColors[62].y, g_edgeColors[62].z, g_edgeColors[62].w);
    fxo_shader_fxo_cb_0[75] = float4(g_edgeColors[63].x, g_edgeColors[63].y, g_edgeColors[63].z, g_edgeColors[63].w);
    fxo_shader_fxo_cb_0[76] = float4(g_fillColors[0].x, g_fillColors[0].y, g_fillColors[0].z, g_fillColors[0].w);
    fxo_shader_fxo_cb_0[77] = float4(g_fillColors[1].x, g_fillColors[1].y, g_fillColors[1].z, g_fillColors[1].w);
    fxo_shader_fxo_cb_0[78] = float4(g_fillColors[2].x, g_fillColors[2].y, g_fillColors[2].z, g_fillColors[2].w);
    fxo_shader_fxo_cb_0[79] = float4(g_fillColors[3].x, g_fillColors[3].y, g_fillColors[3].z, g_fillColors[3].w);
    fxo_shader_fxo_cb_0[80] = float4(g_fillColors[4].x, g_fillColors[4].y, g_fillColors[4].z, g_fillColors[4].w);
    fxo_shader_fxo_cb_0[81] = float4(g_fillColors[5].x, g_fillColors[5].y, g_fillColors[5].z, g_fillColors[5].w);
    fxo_shader_fxo_cb_0[82] = float4(g_fillColors[6].x, g_fillColors[6].y, g_fillColors[6].z, g_fillColors[6].w);
    fxo_shader_fxo_cb_0[83] = float4(g_fillColors[7].x, g_fillColors[7].y, g_fillColors[7].z, g_fillColors[7].w);
    fxo_shader_fxo_cb_0[84] = float4(g_fillColors[8].x, g_fillColors[8].y, g_fillColors[8].z, g_fillColors[8].w);
    fxo_shader_fxo_cb_0[85] = float4(g_fillColors[9].x, g_fillColors[9].y, g_fillColors[9].z, g_fillColors[9].w);
    fxo_shader_fxo_cb_0[86] = float4(g_fillColors[10].x, g_fillColors[10].y, g_fillColors[10].z, g_fillColors[10].w);
    fxo_shader_fxo_cb_0[87] = float4(g_fillColors[11].x, g_fillColors[11].y, g_fillColors[11].z, g_fillColors[11].w);
    fxo_shader_fxo_cb_0[88] = float4(g_fillColors[12].x, g_fillColors[12].y, g_fillColors[12].z, g_fillColors[12].w);
    fxo_shader_fxo_cb_0[89] = float4(g_fillColors[13].x, g_fillColors[13].y, g_fillColors[13].z, g_fillColors[13].w);
    fxo_shader_fxo_cb_0[90] = float4(g_fillColors[14].x, g_fillColors[14].y, g_fillColors[14].z, g_fillColors[14].w);
    fxo_shader_fxo_cb_0[91] = float4(g_fillColors[15].x, g_fillColors[15].y, g_fillColors[15].z, g_fillColors[15].w);
    fxo_shader_fxo_cb_0[92] = float4(g_fillColors[16].x, g_fillColors[16].y, g_fillColors[16].z, g_fillColors[16].w);
    fxo_shader_fxo_cb_0[93] = float4(g_fillColors[17].x, g_fillColors[17].y, g_fillColors[17].z, g_fillColors[17].w);
    fxo_shader_fxo_cb_0[94] = float4(g_fillColors[18].x, g_fillColors[18].y, g_fillColors[18].z, g_fillColors[18].w);
    fxo_shader_fxo_cb_0[95] = float4(g_fillColors[19].x, g_fillColors[19].y, g_fillColors[19].z, g_fillColors[19].w);
    fxo_shader_fxo_cb_0[96] = float4(g_fillColors[20].x, g_fillColors[20].y, g_fillColors[20].z, g_fillColors[20].w);
    fxo_shader_fxo_cb_0[97] = float4(g_fillColors[21].x, g_fillColors[21].y, g_fillColors[21].z, g_fillColors[21].w);
    fxo_shader_fxo_cb_0[98] = float4(g_fillColors[22].x, g_fillColors[22].y, g_fillColors[22].z, g_fillColors[22].w);
    fxo_shader_fxo_cb_0[99] = float4(g_fillColors[23].x, g_fillColors[23].y, g_fillColors[23].z, g_fillColors[23].w);
    fxo_shader_fxo_cb_0[100] = float4(g_fillColors[24].x, g_fillColors[24].y, g_fillColors[24].z, g_fillColors[24].w);
    fxo_shader_fxo_cb_0[101] = float4(g_fillColors[25].x, g_fillColors[25].y, g_fillColors[25].z, g_fillColors[25].w);
    fxo_shader_fxo_cb_0[102] = float4(g_fillColors[26].x, g_fillColors[26].y, g_fillColors[26].z, g_fillColors[26].w);
    fxo_shader_fxo_cb_0[103] = float4(g_fillColors[27].x, g_fillColors[27].y, g_fillColors[27].z, g_fillColors[27].w);
    fxo_shader_fxo_cb_0[104] = float4(g_fillColors[28].x, g_fillColors[28].y, g_fillColors[28].z, g_fillColors[28].w);
    fxo_shader_fxo_cb_0[105] = float4(g_fillColors[29].x, g_fillColors[29].y, g_fillColors[29].z, g_fillColors[29].w);
    fxo_shader_fxo_cb_0[106] = float4(g_fillColors[30].x, g_fillColors[30].y, g_fillColors[30].z, g_fillColors[30].w);
    fxo_shader_fxo_cb_0[107] = float4(g_fillColors[31].x, g_fillColors[31].y, g_fillColors[31].z, g_fillColors[31].w);
    fxo_shader_fxo_cb_0[108] = float4(g_fillColors[32].x, g_fillColors[32].y, g_fillColors[32].z, g_fillColors[32].w);
    fxo_shader_fxo_cb_0[109] = float4(g_fillColors[33].x, g_fillColors[33].y, g_fillColors[33].z, g_fillColors[33].w);
    fxo_shader_fxo_cb_0[110] = float4(g_fillColors[34].x, g_fillColors[34].y, g_fillColors[34].z, g_fillColors[34].w);
    fxo_shader_fxo_cb_0[111] = float4(g_fillColors[35].x, g_fillColors[35].y, g_fillColors[35].z, g_fillColors[35].w);
    fxo_shader_fxo_cb_0[112] = float4(g_fillColors[36].x, g_fillColors[36].y, g_fillColors[36].z, g_fillColors[36].w);
    fxo_shader_fxo_cb_0[113] = float4(g_fillColors[37].x, g_fillColors[37].y, g_fillColors[37].z, g_fillColors[37].w);
    fxo_shader_fxo_cb_0[114] = float4(g_fillColors[38].x, g_fillColors[38].y, g_fillColors[38].z, g_fillColors[38].w);
    fxo_shader_fxo_cb_0[115] = float4(g_fillColors[39].x, g_fillColors[39].y, g_fillColors[39].z, g_fillColors[39].w);
    fxo_shader_fxo_cb_0[116] = float4(g_fillColors[40].x, g_fillColors[40].y, g_fillColors[40].z, g_fillColors[40].w);
    fxo_shader_fxo_cb_0[117] = float4(g_fillColors[41].x, g_fillColors[41].y, g_fillColors[41].z, g_fillColors[41].w);
    fxo_shader_fxo_cb_0[118] = float4(g_fillColors[42].x, g_fillColors[42].y, g_fillColors[42].z, g_fillColors[42].w);
    fxo_shader_fxo_cb_0[119] = float4(g_fillColors[43].x, g_fillColors[43].y, g_fillColors[43].z, g_fillColors[43].w);
    fxo_shader_fxo_cb_0[120] = float4(g_fillColors[44].x, g_fillColors[44].y, g_fillColors[44].z, g_fillColors[44].w);
    fxo_shader_fxo_cb_0[121] = float4(g_fillColors[45].x, g_fillColors[45].y, g_fillColors[45].z, g_fillColors[45].w);
    fxo_shader_fxo_cb_0[122] = float4(g_fillColors[46].x, g_fillColors[46].y, g_fillColors[46].z, g_fillColors[46].w);
    fxo_shader_fxo_cb_0[123] = float4(g_fillColors[47].x, g_fillColors[47].y, g_fillColors[47].z, g_fillColors[47].w);
    fxo_shader_fxo_cb_0[124] = float4(g_fillColors[48].x, g_fillColors[48].y, g_fillColors[48].z, g_fillColors[48].w);
    fxo_shader_fxo_cb_0[125] = float4(g_fillColors[49].x, g_fillColors[49].y, g_fillColors[49].z, g_fillColors[49].w);
    fxo_shader_fxo_cb_0[126] = float4(g_fillColors[50].x, g_fillColors[50].y, g_fillColors[50].z, g_fillColors[50].w);
    fxo_shader_fxo_cb_0[127] = float4(g_fillColors[51].x, g_fillColors[51].y, g_fillColors[51].z, g_fillColors[51].w);
    fxo_shader_fxo_cb_0[128] = float4(g_fillColors[52].x, g_fillColors[52].y, g_fillColors[52].z, g_fillColors[52].w);
    fxo_shader_fxo_cb_0[129] = float4(g_fillColors[53].x, g_fillColors[53].y, g_fillColors[53].z, g_fillColors[53].w);
    fxo_shader_fxo_cb_0[130] = float4(g_fillColors[54].x, g_fillColors[54].y, g_fillColors[54].z, g_fillColors[54].w);
    fxo_shader_fxo_cb_0[131] = float4(g_fillColors[55].x, g_fillColors[55].y, g_fillColors[55].z, g_fillColors[55].w);
    fxo_shader_fxo_cb_0[132] = float4(g_fillColors[56].x, g_fillColors[56].y, g_fillColors[56].z, g_fillColors[56].w);
    fxo_shader_fxo_cb_0[133] = float4(g_fillColors[57].x, g_fillColors[57].y, g_fillColors[57].z, g_fillColors[57].w);
    fxo_shader_fxo_cb_0[134] = float4(g_fillColors[58].x, g_fillColors[58].y, g_fillColors[58].z, g_fillColors[58].w);
    fxo_shader_fxo_cb_0[135] = float4(g_fillColors[59].x, g_fillColors[59].y, g_fillColors[59].z, g_fillColors[59].w);
    fxo_shader_fxo_cb_0[136] = float4(g_fillColors[60].x, g_fillColors[60].y, g_fillColors[60].z, g_fillColors[60].w);
    fxo_shader_fxo_cb_0[137] = float4(g_fillColors[61].x, g_fillColors[61].y, g_fillColors[61].z, g_fillColors[61].w);
    fxo_shader_fxo_cb_0[138] = float4(g_fillColors[62].x, g_fillColors[62].y, g_fillColors[62].z, g_fillColors[62].w);
    fxo_shader_fxo_cb_0[139] = float4(g_fillColors[63].x, g_fillColors[63].y, g_fillColors[63].z, g_fillColors[63].w);

    v0.xyzw = input.sv_position0;

    r0.xy = asuint((asfloat(int4(v0.xyxx)))).xy;
    r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r0.xyzw = asuint((g_maskMap.Load(asint(asfloat(r0.xyzw)).xyz).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_181 = mad(asfloat(r0.xxxx), (255.0f).xxxx, (0.5f).xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_181)).x;
    precise float4 fxo_shader_fxo_precise_307 = (-float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).zzwz) + float4(g_DRRParams.x, g_DRRParams.y, g_DRRParams.z, g_DRRParams.w).xxyx;
    r0.yz = asuint((fxo_shader_fxo_precise_307)).yz;
    r0.yz = asuint((min(asfloat(r0.yyzy), float4(0.0f, 1.0f, 1.0f, 0.0f)))).yz;
    precise float4 fxo_shader_fxo_precise_614 = mad(asfloat(r0.yyzy), float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxyx, float4(0.0f, -1.0f, -1.0f, 0.0f));
    r0.yz = asuint((fxo_shader_fxo_precise_614)).yz;
    r1.zw = asuint((trunc(v0.xxxy))).zw;
    precise float4 fxo_shader_fxo_precise_852 = asfloat(r1.zwzw) + float4(-2.0f, 0.0f, 2.0f, 0.0f);
    r2.xyzw = asuint((fxo_shader_fxo_precise_852)).xyzw;
    r3.xy = asuint((asfloat(int4(abs(asfloat(r2.xyxx)))))).xy;
    r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r3.xyzw = asuint((g_maskMap.Load(asint(asfloat(r3.xyzw)).xyz).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_1187 = mad(asfloat(r3.xxxx), (255.0f).xxxx, (0.5f).xxxx);
    r0.w = asuint((fxo_shader_fxo_precise_1187)).w;
    r0.xyzw = asuint((asfloat(uint4(asfloat(r0.xyzw))))).xyzw;
    r2.x = (r0.wwww & (63u).xxxx).x;
    r1.xy = asuint((float4(r0.yzyy))).xy;
    r0.yz = asuint((min(asfloat(r1.xxwx), asfloat(r2.zzwz)))).yz;
    r3.xy = asuint((asfloat(int4(asfloat(r0.yzyy))))).xy;
    r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r3.xyzw = asuint((g_maskMap.Load(asint(asfloat(r3.xyzw)).xyz).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_1719 = mad(asfloat(r3.xxxx), (255.0f).xxxx, (0.5f).xxxx);
    r0.y = asuint((fxo_shader_fxo_precise_1719)).y;
    r0.y = asuint((asfloat(uint4(asfloat(r0.yyyy))))).y;
    r0.z = (r0.yyyy & (63u).xxxx).z;
    precise float4 fxo_shader_fxo_precise_1943 = asfloat(r1.zwzw) + float4(0.0f, -2.0f, 0.0f, 2.0f);
    r3.xyzw = asuint((fxo_shader_fxo_precise_1943)).xyzw;
    r4.xy = asuint((asfloat(int4(abs(asfloat(r3.xyxx)))))).xy;
    r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r4.xyzw = asuint((g_maskMap.Load(asint(asfloat(r4.xyzw)).xyz).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_2280 = mad(asfloat(r4.xxxx), (255.0f).xxxx, (0.5f).xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_2280)).x;
    r1.x = asuint((asfloat(uint4(asfloat(r1.xxxx))))).x;
    r1.yz = asuint((min(asfloat(r1.zzyz), asfloat(r3.zzwz)))).yz;
    r3.xy = asuint((asfloat(int4(asfloat(r1.yzyy))))).xy;
    r3.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r3.xyzw = asuint((g_maskMap.Load(asint(asfloat(r3.xyzw)).xyz).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_2727 = mad(asfloat(r3.xxxx), (255.0f).xxxx, (0.5f).xxxx);
    r1.y = asuint((fxo_shader_fxo_precise_2727)).y;
    r1.y = asuint((asfloat(uint4(asfloat(r1.yyyy))))).y;
    r1.zw = (r1.yyyx & uint4(0u, 0u, 63u, 63u)).zw;
    r2.y = asuint((asfloat((asint(asfloat(r0.zzzz)) != asint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).y;
    r0.z = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.zzzz) : asfloat(r2.xxxx))).z;
    r0.z = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.xxxx) : asfloat(r0.zzzz))).z;
    r0.y = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r0.yyyy))))).y;
    r0.y = (r0.yyyy & (63u).xxxx).y;
    r0.y = asuint((asfloat((asint(asfloat(r0.yyyy)) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
    r0.y = (r0.yyyy & r2.yyyy).y;
    r0.w = asuint((asfloat((asint(asfloat(r1.zzzz)) != asint(asfloat(r1.wwww))) ? 0xffffffffu : 0u))).w;
    r2.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.wwww) : asfloat(r0.zzzz))).x;
    r1.z = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.zzzz) : asfloat(r2.xxxx))).z;
    r1.z = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.wwww) : asfloat(r1.zzzz))).z;
    r1.x = asuint((asfloat(asuint(asfloat(r1.xxxx)) | asuint(asfloat(r1.yyyy))))).x;
    r1.x = (r1.xxxx & (63u).xxxx).x;
    r1.x = asuint((asfloat((asint(asfloat(r1.xxxx)) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
    r1.y = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.zzzz) : asfloat(r0.zzzz))).y;
    r0.w = (r0.wwww & r1.xxxx).w;
    r0.w = (r1.yyyy & r0.wwww).w;
    r0.y = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).y;
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        r0.z = (r0.xxxx & (128u).xxxx).z;
        if (asuint((asfloat(r0.zzzz)).x) != 0u) {
            if (asuint((asfloat(r0.yyyy)).x) != 0u) {
                r0.z = (r0.xxxx & (63u).xxxx).z;
                o0.xyzw = (fxo_shader_fxo_cb_0[(12 + asuint((asfloat(r0.zzzz)).x))].xyzw).xyzw;
            }
            else {
                r0.z = (r0.xxxx & (63u).xxxx).z;
                o0.xyzw = (fxo_shader_fxo_cb_0[(76 + asuint((asfloat(r0.zzzz)).x))].xyzw).xyzw;
            }
        }
        else {
            r0.x = (r0.xxxx & (63u).xxxx).x;
            r1.x = asuint(((0.0f).xxxx)).x;
            r1.w = asuint((fxo_shader_fxo_cb_0[(12 + asuint((asfloat(r0.yyyy)).x))].wwww)).w;
            o0.xyzw = (asuint(asfloat(r0.yyyy)) != 0u ? fxo_shader_fxo_cb_0[(12 + asuint((asfloat(r0.xxxx)).x))].xyzw : asfloat(r1.xxxw)).xyzw;
        }
    }
    else {
        o0.xyzw = (fxo_shader_fxo_cb_0[(12 + asuint((asfloat(r0.yyyy)).x))].xyzw).xyzw;
    }
    output.sv_target0 = o0.xyzw;
    return output;
}

technique Apply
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
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 15;
            StencilMask = 15;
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
        PixelShader = compile ps_4_0 fxo_entry1(g_destructibleOverlayMode, g_overlayMode);
    }
}

technique ApplySimple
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
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 15;
            StencilMask = 15;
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
        PixelShader = compile ps_4_0 fxo_entry2();
    }
}

technique DebugView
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
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 15;
            StencilMask = 15;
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
        PixelShader = compile ps_4_0 fxo_entry3(g_destructibleOverlayMode, g_overlayMode);
    }
}

technique DetectEdges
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
            CullMode = CW;
            FillMode = SOLID;
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 15;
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
        PixelShader = compile ps_4_0 fxo_entry5(g_destructibleOverlayMode, g_overlayMode);
    }
}

technique DetectEdgesAndApply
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
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = CW;
            FillMode = SOLID;
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 15;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry6(g_destructibleOverlayMode, g_overlayMode);
    }
}

technique DetectEdgesAndApplySimple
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
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = CW;
            FillMode = SOLID;
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 15;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry7();
    }
}

technique DetectEdgesSimple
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
            CullMode = CW;
            FillMode = SOLID;
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 15;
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
        PixelShader = compile ps_4_0 fxo_entry8();
    }
}

