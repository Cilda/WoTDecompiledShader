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
bool dynamicObject < int exposed = 1; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
float g_ditherCoeff < int exposed = 1; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; >;
int alphaReference < int exposed = 1; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 TintlColor < int exposed = 1; string name = "Tint Color"; string groupName = "Volumetric Settings.Diffuse Map"; string control = "ColorPicker"; string alphaMode = "Alpha"; >;
float4 diffuseUVSpeedAlphaOffset < int exposed = 1; string xyName = "Diffuse UV Speed"; string zName = "Distortion Vertex Alpha Modulate"; string wName = "Camera Offset"; string xyGroupName = "Volumetric Settings.Diffuse Map"; string zGroupName = "Volumetric Settings.Distortion Map"; string wGroupName = "Volumetric Settings.Other"; >;
float4 distortion_UV_Speed_Amount < int exposed = 1; string xyName = "Distortion UV Speed"; string zwName = "Distortion UV Amount"; string groupName = "Volumetric Settings.Distortion Map"; >;
float4 lightMultipliers < int exposed = 1; string xName = "HDR Multiplier"; string yName = "Scattered Light Multiplier"; string zName = "Indirect Light Multiplier"; string groupName = "Volumetric Settings.Lighting"; >;
float3 selfIllumLight < int exposed = 1; string name = "Self Illum Light"; string desc = "Coloured Self Illumination Light"; string groupName = "Volumetric Settings.Lighting"; string control = "ColorPicker"; >;
float4 FreshnelColor < int exposed = 1; string name = "Freshnel Color"; string groupName = "Volumetric Settings.Alpha Freshnel"; string control = "ColorPicker"; string alphaMode = "None"; >;
float4 alphaFadeAmountFresnel < int exposed = 1; string xName = "Fade Min Alpha"; string yName = "Alpha Trim Amount"; string zName = "Fresnel Falloff"; string wName = "Fresnel Offset"; string xGroupName = "Volumetric Settings.Other"; string yGroupName = "Volumetric Settings.Alpha Trim"; string zwGroupName = "Volumetric Settings.Alpha Freshnel"; >;
float softFactor < int exposed = 1; string name = "Soft Factor"; string groupName = "Volumetric Settings.Other"; >;
float fadeMinDistance < int exposed = 1; string name = "Fade Min Distance"; string groupName = "Volumetric Settings.Other"; >;
float fadeMaxDistance < int exposed = 1; string name = "Fade Max Distance"; string groupName = "Volumetric Settings.Other"; >;
bool g_enableEnvMultiplier < int exposed = 1; string name = "Enable Environment Luminance Multipliers"; string groupName = "Environment override"; string desc = "Controls whether VFX models multiplier parameter from Environment settings is applied"; >;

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
selection bool enableLighting < int exposed = 1; string name = "Enable Lighting"; string desc = "Enable lighting for smoke, sand, etc."; string groupName = "Volumetric Settings.Lighting"; > = false : [true, false];
selection bool alphaFreshnelEnable < int exposed = 1; string name = "Useb Alpha Freshnel"; string groupName = "Volumetric Settings.Alpha Freshnel"; > = false : [true, false];
selection bool alphaAdditiveEnable < int exposed = 1; string name = "Use Alpha Trim"; string groupName = "Volumetric Settings.Alpha Trim"; > = false : [true, false];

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
texture2D diffuseMap < int exposed = 1; string name = "Diffuse Map"; string desc = "The albedo map for the material"; string groupName = "Volumetric Settings.Diffuse Map"; >;
Texture2D distortionMap < int exposed = 1; string name = "Distortion Map"; string desc = "The distortion map for the material"; string groupName = "Volumetric Settings.Distortion Map"; >;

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
        AddressU = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressV = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressW = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler distortionSampler = sampler_state
{
    Texture = distortionMap;
    SamplerState = SamplerState {
        AddressU = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressV = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressW = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float texcoord4 : TEXCOORD4;
    float4 texcoord2 : TEXCOORD2;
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
    float4 color0 : COLOR0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool fxo_selection0, uniform bool fxo_selection1)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    float4 o4 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            uint4 r5 = 0u;

            v0.xyzw = input.position0;
            v1.x = asfloat(input.normal0);
            v2.xyzw = input.color0;
            v3.xy = input.texcoord0;

            precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
            precise float4 fxo_shader_fxo_precise_162 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_162)).xyz;
            precise float4 fxo_shader_fxo_precise_350 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_350)).xyz;
            precise float4 fxo_shader_fxo_precise_538 = asfloat(r0.xyzx) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_538)).xyz;
            r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
            r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
            r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
            r1.yz = asuint((float4(r1.xxyx))).yz;
            r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
            r1.x = asuint((float4(r0.wwww))).x;
            precise float4 fxo_shader_fxo_precise_1002 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            r1.xyz = asuint((fxo_shader_fxo_precise_1002)).xyz;
            precise float4 fxo_shader_fxo_precise_1166 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
            r2.xyz = asuint((fxo_shader_fxo_precise_1166)).xyz;
            precise float4 fxo_shader_fxo_precise_1343 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r2.xyxz));
            r1.xyw = asuint((fxo_shader_fxo_precise_1343)).xyw;
            precise float4 fxo_shader_fxo_precise_1542 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r1.xywx));
            r1.xyz = asuint((fxo_shader_fxo_precise_1542)).xyz;
            r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
            r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_1866 = asfloat(r0.wwww) * asfloat(r1.xxyz);
            r1.yzw = asuint((fxo_shader_fxo_precise_1866)).yzw;
            precise float4 fxo_shader_fxo_precise_1988 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
            r2.xyzw = asuint((fxo_shader_fxo_precise_1988)).xyzw;
            precise float4 fxo_shader_fxo_precise_2191 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_2191)).xyzw;
            precise float4 fxo_shader_fxo_precise_2416 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_2416)).xyzw;
            precise float4 fxo_shader_fxo_precise_2641 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
            r2.xyzw = asuint((fxo_shader_fxo_precise_2641)).xyzw;
            precise float4 fxo_shader_fxo_precise_2844 = asfloat(r2.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
            o0.z = (fxo_shader_fxo_precise_2844).z;
            precise float4 fxo_shader_fxo_precise_3068 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
            r3.xyz = asuint((fxo_shader_fxo_precise_3068)).xyz;
            r0.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
            r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_3373 = asfloat(r0.wwww) * asfloat(r3.xyzx);
            r3.xyz = asuint((fxo_shader_fxo_precise_3373)).xyz;
            r0.w = asuint((dot(asfloat(r3.yzxy).xyz, asfloat(r1.yzwy).xyz).xxxx)).w;
            precise float4 fxo_shader_fxo_precise_3572 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
            r0.w = asuint((fxo_shader_fxo_precise_3572)).w;
            r0.w = asuint((log2(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_3739 = asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
            r0.w = asuint((fxo_shader_fxo_precise_3739)).w;
            r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_4003 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
            r0.w = asuint((fxo_shader_fxo_precise_4003)).w;
            precise float4 fxo_shader_fxo_precise_4118 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
            r3.xyz = asuint((fxo_shader_fxo_precise_4118)).xyz;
            precise float4 fxo_shader_fxo_precise_4297 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
            r3.w = asuint((fxo_shader_fxo_precise_4297)).w;
            precise float4 fxo_shader_fxo_precise_4524 = mad(asfloat(r0.wwww), asfloat(r3.xyzw), v2.xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_4524)).xyzw;
            precise float4 fxo_shader_fxo_precise_4661 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
            o2.xy = (fxo_shader_fxo_precise_4661).xy;
            precise float4 fxo_shader_fxo_precise_4936 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
            r4.xy = asuint((fxo_shader_fxo_precise_4936)).xy;
            precise float4 fxo_shader_fxo_precise_5215 = (-asfloat(r3.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
            r0.w = asuint((fxo_shader_fxo_precise_5215)).w;
            precise float4 fxo_shader_fxo_precise_5447 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
            r4.zw = asuint((fxo_shader_fxo_precise_5447)).zw;
            precise float4 fxo_shader_fxo_precise_5687 = mad(asfloat(r4.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r4.xyxx));
            o1.xy = (fxo_shader_fxo_precise_5687).xy;
            o1.zw = ((-asfloat(r4.zzzw))).zw;
            precise float4 fxo_shader_fxo_precise_5873 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
            r4.xyz = asuint((fxo_shader_fxo_precise_5873)).xyz;
            r1.x = asuint(((1.0f).xxxx)).x;
            r5.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
            r5.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
            r5.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
            r1.xyz = asuint((max(asfloat(r5.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
        }
    }
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_6617 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
            r1.xyz = asuint((fxo_shader_fxo_precise_6617)).xyz;
            precise float4 fxo_shader_fxo_precise_6814 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r4.xyzx), asfloat(r1.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_6814)).xyz;
            precise float4 fxo_shader_fxo_precise_7033 = asfloat(r1.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, 0.0f).xyzx;
            r1.xyz = asuint((fxo_shader_fxo_precise_7033)).xyz;
            precise float4 fxo_shader_fxo_precise_7210 = asfloat(r1.xyzx) * asfloat(r3.xyzx);
            r3.xyz = asuint((fxo_shader_fxo_precise_7210)).xyz;
            precise float4 fxo_shader_fxo_precise_7332 = asfloat(r3.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_7332)).xyzw;
            precise float4 fxo_shader_fxo_precise_7507 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
            o3.xyz = (fxo_shader_fxo_precise_7507).xyz;
        }
        else {

            v0.xyzw = input.position0;
            v1.x = asfloat(input.normal0);
            v2.xyzw = input.color0;
            v3.xy = input.texcoord0;

            precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
            precise float4 fxo_shader_fxo_precise_162 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_162)).xyz;
            precise float4 fxo_shader_fxo_precise_350 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_350)).xyz;
            precise float4 fxo_shader_fxo_precise_538 = asfloat(r0.xyzx) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_538)).xyz;
            r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
            r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
            r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
            r1.yz = asuint((float4(r1.xxyx))).yz;
            r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
            r1.x = asuint((float4(r0.wwww))).x;
            precise float4 fxo_shader_fxo_precise_1002 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            r1.xyz = asuint((fxo_shader_fxo_precise_1002)).xyz;
            precise float4 fxo_shader_fxo_precise_1166 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).yzxy;
            r2.xyz = asuint((fxo_shader_fxo_precise_1166)).xyz;
            precise float4 fxo_shader_fxo_precise_1343 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).yzyx, asfloat(r2.xyxz));
            r1.xyw = asuint((fxo_shader_fxo_precise_1343)).xyw;
            precise float4 fxo_shader_fxo_precise_1542 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).yzxy, asfloat(r1.xywx));
            r1.xyz = asuint((fxo_shader_fxo_precise_1542)).xyz;
            r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
            r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_1866 = asfloat(r0.wwww) * asfloat(r1.xxyz);
            r1.yzw = asuint((fxo_shader_fxo_precise_1866)).yzw;
            precise float4 fxo_shader_fxo_precise_1988 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
            r2.xyzw = asuint((fxo_shader_fxo_precise_1988)).xyzw;
            precise float4 fxo_shader_fxo_precise_2191 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_2191)).xyzw;
            precise float4 fxo_shader_fxo_precise_2416 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_2416)).xyzw;
            precise float4 fxo_shader_fxo_precise_2641 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
            r2.xyzw = asuint((fxo_shader_fxo_precise_2641)).xyzw;
            precise float4 fxo_shader_fxo_precise_2844 = asfloat(r2.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
            o0.z = (fxo_shader_fxo_precise_2844).z;
            precise float4 fxo_shader_fxo_precise_3068 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
            o2.xy = (fxo_shader_fxo_precise_3068).xy;
            precise float4 fxo_shader_fxo_precise_3343 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
            r3.xy = asuint((fxo_shader_fxo_precise_3343)).xy;
            precise float4 fxo_shader_fxo_precise_3622 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
            r0.w = asuint((fxo_shader_fxo_precise_3622)).w;
            precise float4 fxo_shader_fxo_precise_3845 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
            r3.zw = asuint((fxo_shader_fxo_precise_3845)).zw;
            precise float4 fxo_shader_fxo_precise_4085 = mad(asfloat(r3.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r3.xyxx));
            o1.xy = (fxo_shader_fxo_precise_4085).xy;
            o1.zw = ((-asfloat(r3.zzzw))).zw;
            precise float4 fxo_shader_fxo_precise_4269 = float4(g_HDRParams.x, g_HDRParams.y, g_HDRParams.z, g_HDRParams.w).yyyy * float4(g_sunLight.m_color.x, g_sunLight.m_color.y, g_sunLight.m_color.z, g_sunLight.m_color.w).xyzx;
            r3.xyz = asuint((fxo_shader_fxo_precise_4269)).xyz;
            r1.x = asuint(((1.0f).xxxx)).x;
            r4.x = asuint((dot(float4(g_sh9[0].x, g_sh9[0].y, g_sh9[0].z, g_sh9[0].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).x;
            r4.y = asuint((dot(float4(g_sh9[1].x, g_sh9[1].y, g_sh9[1].z, g_sh9[1].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).y;
            r4.z = asuint((dot(float4(g_sh9[2].x, g_sh9[2].y, g_sh9[2].z, g_sh9[2].w).xyzw.xyzw, asfloat(r1.xyzw).xyzw).xxxx)).z;
            r1.xyz = asuint((max(asfloat(r4.xyzx), float4(1e-04f, 1e-04f, 1e-04f, 0.0f)))).xyz;
            precise float4 fxo_shader_fxo_precise_5013 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).zzzz;
            r1.xyz = asuint((fxo_shader_fxo_precise_5013)).xyz;
            precise float4 fxo_shader_fxo_precise_5210 = mad(float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).yyyy, asfloat(r3.xyzx), asfloat(r1.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_5210)).xyz;
            precise float4 fxo_shader_fxo_precise_5429 = asfloat(r1.xyzx) + float4(selfIllumLight.x, selfIllumLight.y, selfIllumLight.z, 0.0f).xyzx;
            r1.xyz = asuint((fxo_shader_fxo_precise_5429)).xyz;
            precise float4 fxo_shader_fxo_precise_5606 = asfloat(r1.xyzx) * v2.xyzx;
            r1.xyz = asuint((fxo_shader_fxo_precise_5606)).xyz;
            r1.w = asuint((v2.wwww)).w;
            precise float4 fxo_shader_fxo_precise_5751 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_5751)).xyzw;
            precise float4 fxo_shader_fxo_precise_5926 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
            o3.xyz = (fxo_shader_fxo_precise_5926).xyz;
        }
    }
    else {
        if (fxo_selection0 == true) {

            v0.xyzw = input.position0;
            v1.x = asfloat(input.normal0);
            v2.xyzw = input.color0;
            v3.xy = input.texcoord0;

            precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
            precise float4 fxo_shader_fxo_precise_162 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_162)).xyz;
            precise float4 fxo_shader_fxo_precise_350 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_350)).xyz;
            precise float4 fxo_shader_fxo_precise_538 = asfloat(r0.xyzx) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_538)).xyz;
            r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
            r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
            r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
            r1.yz = asuint((float4(r1.xxyx))).yz;
            r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
            r1.x = asuint((float4(r0.wwww))).x;
            precise float4 fxo_shader_fxo_precise_1002 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            r1.xyz = asuint((fxo_shader_fxo_precise_1002)).xyz;
            precise float4 fxo_shader_fxo_precise_1166 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
            r2.xyz = asuint((fxo_shader_fxo_precise_1166)).xyz;
            precise float4 fxo_shader_fxo_precise_1343 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
            r1.xyw = asuint((fxo_shader_fxo_precise_1343)).xyw;
            precise float4 fxo_shader_fxo_precise_1542 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
            r1.xyz = asuint((fxo_shader_fxo_precise_1542)).xyz;
            r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
            r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_1866 = asfloat(r0.wwww) * asfloat(r1.xyzx);
            r1.xyz = asuint((fxo_shader_fxo_precise_1866)).xyz;
            precise float4 fxo_shader_fxo_precise_1988 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
            r2.xyzw = asuint((fxo_shader_fxo_precise_1988)).xyzw;
            precise float4 fxo_shader_fxo_precise_2191 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_2191)).xyzw;
            precise float4 fxo_shader_fxo_precise_2416 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_2416)).xyzw;
            precise float4 fxo_shader_fxo_precise_2641 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
            r2.xyzw = asuint((fxo_shader_fxo_precise_2641)).xyzw;
            precise float4 fxo_shader_fxo_precise_2844 = asfloat(r2.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
            o0.z = (fxo_shader_fxo_precise_2844).z;
            precise float4 fxo_shader_fxo_precise_3068 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
            r3.xyz = asuint((fxo_shader_fxo_precise_3068)).xyz;
            r0.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
            r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_3373 = asfloat(r0.wwww) * asfloat(r3.xyzx);
            r3.xyz = asuint((fxo_shader_fxo_precise_3373)).xyz;
            r0.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
            precise float4 fxo_shader_fxo_precise_3572 = (-abs(asfloat(r0.wwww))) + (1.0f).xxxx;
            r0.w = asuint((fxo_shader_fxo_precise_3572)).w;
            r0.w = asuint((log2(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_3739 = asfloat(r0.wwww) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).zzzz;
            r0.w = asuint((fxo_shader_fxo_precise_3739)).w;
            r0.w = asuint((exp2(asfloat(r0.wwww)))).w;
            precise float4 fxo_shader_fxo_precise_4003 = (-asfloat(r0.wwww)) + (1.0f).xxxx;
            r0.w = asuint((fxo_shader_fxo_precise_4003)).w;
            precise float4 fxo_shader_fxo_precise_4118 = (-v2.xyzx) + float4(FreshnelColor.x, FreshnelColor.y, FreshnelColor.z, FreshnelColor.w).xyzx;
            r1.xyz = asuint((fxo_shader_fxo_precise_4118)).xyz;
            precise float4 fxo_shader_fxo_precise_4297 = mad((-v2.wwww), float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).wwww, (-v2.wwww));
            r1.w = asuint((fxo_shader_fxo_precise_4297)).w;
            precise float4 fxo_shader_fxo_precise_4524 = mad(asfloat(r0.wwww), asfloat(r1.xyzw), v2.xyzw);
            r1.xyzw = asuint((fxo_shader_fxo_precise_4524)).xyzw;
            precise float4 fxo_shader_fxo_precise_4661 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
            o2.xy = (fxo_shader_fxo_precise_4661).xy;
            precise float4 fxo_shader_fxo_precise_4936 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
            r3.xy = asuint((fxo_shader_fxo_precise_4936)).xy;
            precise float4 fxo_shader_fxo_precise_5215 = (-asfloat(r1.wwww)) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
            r0.w = asuint((fxo_shader_fxo_precise_5215)).w;
            precise float4 fxo_shader_fxo_precise_5447 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
            r3.zw = asuint((fxo_shader_fxo_precise_5447)).zw;
            precise float4 fxo_shader_fxo_precise_5687 = mad(asfloat(r3.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r3.xyxx));
            o1.xy = (fxo_shader_fxo_precise_5687).xy;
            o1.zw = ((-asfloat(r3.zzzw))).zw;
            precise float4 fxo_shader_fxo_precise_5873 = asfloat(r1.xyzw) * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_5873)).xyzw;
            precise float4 fxo_shader_fxo_precise_6048 = asfloat(r1.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
            o3.xyz = (fxo_shader_fxo_precise_6048).xyz;
        }
        else {

            v0.xyzw = input.position0;
            v1.x = asfloat(input.normal0);
            v2.xyzw = input.color0;
            v3.xy = input.texcoord0;

            precise float4 fxo_shader_fxo_precise_0 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_0)).xyz;
            precise float4 fxo_shader_fxo_precise_162 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_162)).xyz;
            precise float4 fxo_shader_fxo_precise_350 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xyzx));
            r0.xyz = asuint((fxo_shader_fxo_precise_350)).xyz;
            precise float4 fxo_shader_fxo_precise_538 = asfloat(r0.xyzx) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_538)).xyz;
            precise float4 fxo_shader_fxo_precise_713 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_713)).xyzw;
            precise float4 fxo_shader_fxo_precise_914 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_914)).xyzw;
            precise float4 fxo_shader_fxo_precise_1137 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_1137)).xyzw;
            precise float4 fxo_shader_fxo_precise_1362 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_1362)).xyzw;
            precise float4 fxo_shader_fxo_precise_1565 = asfloat(r1.zzzz) + (-float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).wwww);
            o0.z = (fxo_shader_fxo_precise_1565).z;
            precise float4 fxo_shader_fxo_precise_1789 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).xyxx, v3.xyxx);
            o2.xy = (fxo_shader_fxo_precise_1789).xy;
            precise float4 fxo_shader_fxo_precise_2064 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).xyxx, v3.xyxx);
            r2.xy = asuint((fxo_shader_fxo_precise_2064)).xy;
            precise float4 fxo_shader_fxo_precise_2343 = (-v2.wwww) + float4(diffuseUVSpeedAlphaOffset.x, diffuseUVSpeedAlphaOffset.y, diffuseUVSpeedAlphaOffset.z, diffuseUVSpeedAlphaOffset.w).zzzz;
            r0.w = asuint((fxo_shader_fxo_precise_2343)).w;
            precise float4 fxo_shader_fxo_precise_2566 = abs(asfloat(r0.wwww)) * float4(distortion_UV_Speed_Amount.x, distortion_UV_Speed_Amount.y, distortion_UV_Speed_Amount.z, distortion_UV_Speed_Amount.w).zzzw;
            r2.zw = asuint((fxo_shader_fxo_precise_2566)).zw;
            precise float4 fxo_shader_fxo_precise_2806 = mad(asfloat(r2.zwzz), float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r2.xyxx));
            o1.xy = (fxo_shader_fxo_precise_2806).xy;
            o1.zw = ((-asfloat(r2.zzzw))).zw;
            precise float4 fxo_shader_fxo_precise_2988 = v2.xyzw * float4(TintlColor.x, TintlColor.y, TintlColor.z, TintlColor.w).xyzw;
            r2.xyzw = asuint((fxo_shader_fxo_precise_2988)).xyzw;
            precise float4 fxo_shader_fxo_precise_3154 = asfloat(r2.xyzx) * float4(lightMultipliers.x, lightMultipliers.y, lightMultipliers.z, lightMultipliers.w).xxxx;
            o3.xyz = (fxo_shader_fxo_precise_3154).xyz;
        }
    }
    r0.w = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww) ? 0xffffffffu : 0u))).w;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_7916 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_7916)).xyzw;
            precise float4 fxo_shader_fxo_precise_8138 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_8138)).xyzw;
            r1.xy = asuint((max(asfloat(r3.ywyy), asfloat(r3.xzxx)))).xy;
            r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_8497 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
            r1.y = asuint((fxo_shader_fxo_precise_8497)).y;
            precise float4 fxo_shader_fxo_precise_8778 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
            r1.y = asuint((fxo_shader_fxo_precise_8778)).y;
            precise float4 fxo_shader_fxo_precise_9049 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_9049)).x;
            r0.w = (r0.wwww & r1.xxxx).w;
            r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_9399 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
            r3.xyz = asuint((fxo_shader_fxo_precise_9399)).xyz;
            r1.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
            r1.z = asuint((rsqrt(asfloat(r1.yyyy)))).z;
            precise float4 fxo_shader_fxo_precise_9704 = asfloat(r1.zzzz) * asfloat(r3.xxyz);
            r3.xzw = asuint((fxo_shader_fxo_precise_9704)).xzw;
            r2.z = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).z;
            r2.z = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r3.yyyy) : (0.001f).xxxx)).z;
            precise float4 fxo_shader_fxo_precise_10004 = asfloat(r2.zzzz) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
            r2.z = asuint((fxo_shader_fxo_precise_10004)).z;
            r3.y = asuint((exp2((-asfloat(r2.zzzz))))).y;
            precise float4 fxo_shader_fxo_precise_10353 = (-asfloat(r3.yyyy)) + (1.0f).xxxx;
            r3.y = asuint((fxo_shader_fxo_precise_10353)).y;
            precise float4 fxo_shader_fxo_precise_10471 = asfloat(r3.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
            r3.y = asuint((fxo_shader_fxo_precise_10471)).y;
            precise float4 fxo_shader_fxo_precise_10662 = asfloat(r3.yyyy) / asfloat(r2.zzzz);
            r2.z = asuint((fxo_shader_fxo_precise_10662)).z;
            precise float4 fxo_shader_fxo_precise_10782 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
            r3.y = asuint((fxo_shader_fxo_precise_10782)).y;
            r3.y = asuint((max(asfloat(r3.yyyy), (0.0f).xxxx))).y;
            precise float4 fxo_shader_fxo_precise_11165 = asfloat(r2.zzzz) * asfloat(r3.yyyy);
            r3.y = asuint((fxo_shader_fxo_precise_11165)).y;
            r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
            r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_11483 = asfloat(r1.xxxx) * asfloat(r3.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_11483)).x;
            r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_11650 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
            r3.xzw = asuint((fxo_shader_fxo_precise_11650)).xzw;
            precise float4 fxo_shader_fxo_precise_11913 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
            r1.x = asuint((fxo_shader_fxo_precise_11913)).x;
            r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_12260 = asfloat(r1.xxxx) * asfloat(r2.zzzz);
            r1.x = asuint((fxo_shader_fxo_precise_12260)).x;
            r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
            r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_12489 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.x = asuint((fxo_shader_fxo_precise_12489)).x;
            precise float4 fxo_shader_fxo_precise_12607 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_12607)).z;
            precise float4 fxo_shader_fxo_precise_12725 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
            r1.x = asuint((fxo_shader_fxo_precise_12725)).x;
            precise float4 fxo_shader_fxo_precise_12867 = asfloat(r1.xxxx) * asfloat(r3.xxzw);
            r3.xzw = asuint((fxo_shader_fxo_precise_12867)).xzw;
            r1.x = asuint((exp2((-asfloat(r3.yyyy))))).x;
            r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_13100 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.x = asuint((fxo_shader_fxo_precise_13100)).x;
            precise float4 fxo_shader_fxo_precise_13218 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_13218)).z;
            precise float4 fxo_shader_fxo_precise_13336 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
            r0.w = asuint((fxo_shader_fxo_precise_13336)).w;
            precise float4 fxo_shader_fxo_precise_13478 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r3.xzwx));
            r3.xyz = asuint((fxo_shader_fxo_precise_13478)).xyz;
            precise float4 fxo_shader_fxo_precise_13739 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
            r3.xyz = asuint((fxo_shader_fxo_precise_13739)).xyz;
            precise float4 fxo_shader_fxo_precise_14006 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
            r3.w = asuint((fxo_shader_fxo_precise_14006)).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_6335 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_6335)).xyzw;
            precise float4 fxo_shader_fxo_precise_6557 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_6557)).xyzw;
            r1.xy = asuint((max(asfloat(r3.ywyy), asfloat(r3.xzxx)))).xy;
            r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_6916 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
            r1.y = asuint((fxo_shader_fxo_precise_6916)).y;
            precise float4 fxo_shader_fxo_precise_7197 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
            r1.y = asuint((fxo_shader_fxo_precise_7197)).y;
            precise float4 fxo_shader_fxo_precise_7468 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_7468)).x;
            r0.w = (r0.wwww & r1.xxxx).w;
            r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_7818 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
            r3.xyz = asuint((fxo_shader_fxo_precise_7818)).xyz;
            r1.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
            r1.z = asuint((rsqrt(asfloat(r1.yyyy)))).z;
            precise float4 fxo_shader_fxo_precise_8123 = asfloat(r1.zzzz) * asfloat(r3.xxyz);
            r3.xzw = asuint((fxo_shader_fxo_precise_8123)).xzw;
            r2.z = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).z;
            r2.z = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r3.yyyy) : (0.001f).xxxx)).z;
            precise float4 fxo_shader_fxo_precise_8423 = asfloat(r2.zzzz) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
            r2.z = asuint((fxo_shader_fxo_precise_8423)).z;
            r3.y = asuint((exp2((-asfloat(r2.zzzz))))).y;
            precise float4 fxo_shader_fxo_precise_8770 = (-asfloat(r3.yyyy)) + (1.0f).xxxx;
            r3.y = asuint((fxo_shader_fxo_precise_8770)).y;
            precise float4 fxo_shader_fxo_precise_8886 = asfloat(r3.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
            r3.y = asuint((fxo_shader_fxo_precise_8886)).y;
            precise float4 fxo_shader_fxo_precise_9075 = asfloat(r3.yyyy) / asfloat(r2.zzzz);
            r2.z = asuint((fxo_shader_fxo_precise_9075)).z;
            precise float4 fxo_shader_fxo_precise_9193 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
            r3.y = asuint((fxo_shader_fxo_precise_9193)).y;
            r3.y = asuint((max(asfloat(r3.yyyy), (0.0f).xxxx))).y;
            precise float4 fxo_shader_fxo_precise_9574 = asfloat(r2.zzzz) * asfloat(r3.yyyy);
            r3.y = asuint((fxo_shader_fxo_precise_9574)).y;
            r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
            r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_9890 = asfloat(r1.xxxx) * asfloat(r3.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_9890)).x;
            r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_10055 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
            r3.xzw = asuint((fxo_shader_fxo_precise_10055)).xzw;
            precise float4 fxo_shader_fxo_precise_10318 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
            r1.x = asuint((fxo_shader_fxo_precise_10318)).x;
            r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_10665 = asfloat(r1.xxxx) * asfloat(r2.zzzz);
            r1.x = asuint((fxo_shader_fxo_precise_10665)).x;
            r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
            r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_10894 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.x = asuint((fxo_shader_fxo_precise_10894)).x;
            precise float4 fxo_shader_fxo_precise_11012 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_11012)).z;
            precise float4 fxo_shader_fxo_precise_11130 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
            r1.x = asuint((fxo_shader_fxo_precise_11130)).x;
            precise float4 fxo_shader_fxo_precise_11272 = asfloat(r1.xxxx) * asfloat(r3.xxzw);
            r3.xzw = asuint((fxo_shader_fxo_precise_11272)).xzw;
            r1.x = asuint((exp2((-asfloat(r3.yyyy))))).x;
            r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_11505 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.x = asuint((fxo_shader_fxo_precise_11505)).x;
            precise float4 fxo_shader_fxo_precise_11623 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_11623)).z;
            precise float4 fxo_shader_fxo_precise_11741 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
            r0.w = asuint((fxo_shader_fxo_precise_11741)).w;
            precise float4 fxo_shader_fxo_precise_11883 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r3.xzwx));
            r3.xyz = asuint((fxo_shader_fxo_precise_11883)).xyz;
            precise float4 fxo_shader_fxo_precise_12144 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
            r3.xyz = asuint((fxo_shader_fxo_precise_12144)).xyz;
            precise float4 fxo_shader_fxo_precise_12411 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
            r3.w = asuint((fxo_shader_fxo_precise_12411)).w;
        }
    }
    else {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_6457 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_6457)).xyzw;
            precise float4 fxo_shader_fxo_precise_6679 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_6679)).xyzw;
            r1.xy = asuint((max(asfloat(r3.ywyy), asfloat(r3.xzxx)))).xy;
            r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_7038 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
            r1.y = asuint((fxo_shader_fxo_precise_7038)).y;
            precise float4 fxo_shader_fxo_precise_7319 = saturate(asfloat(r1.yyyy) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
            r1.y = asuint((fxo_shader_fxo_precise_7319)).y;
            precise float4 fxo_shader_fxo_precise_7590 = asfloat(r1.yyyy) * asfloat(r1.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_7590)).x;
            r0.w = (r0.wwww & r1.xxxx).w;
            r1.x = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_7940 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
            r3.xyz = asuint((fxo_shader_fxo_precise_7940)).xyz;
            r1.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
            r1.z = asuint((rsqrt(asfloat(r1.yyyy)))).z;
            precise float4 fxo_shader_fxo_precise_8245 = asfloat(r1.zzzz) * asfloat(r3.xxyz);
            r3.xzw = asuint((fxo_shader_fxo_precise_8245)).xzw;
            r2.z = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).z;
            r2.z = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r3.yyyy) : (0.001f).xxxx)).z;
            precise float4 fxo_shader_fxo_precise_8545 = asfloat(r2.zzzz) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
            r2.z = asuint((fxo_shader_fxo_precise_8545)).z;
            r3.y = asuint((exp2((-asfloat(r2.zzzz))))).y;
            precise float4 fxo_shader_fxo_precise_8892 = (-asfloat(r3.yyyy)) + (1.0f).xxxx;
            r3.y = asuint((fxo_shader_fxo_precise_8892)).y;
            precise float4 fxo_shader_fxo_precise_9008 = asfloat(r3.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
            r3.y = asuint((fxo_shader_fxo_precise_9008)).y;
            precise float4 fxo_shader_fxo_precise_9197 = asfloat(r3.yyyy) / asfloat(r2.zzzz);
            r2.z = asuint((fxo_shader_fxo_precise_9197)).z;
            precise float4 fxo_shader_fxo_precise_9315 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
            r3.y = asuint((fxo_shader_fxo_precise_9315)).y;
            r3.y = asuint((max(asfloat(r3.yyyy), (0.0f).xxxx))).y;
            precise float4 fxo_shader_fxo_precise_9696 = asfloat(r2.zzzz) * asfloat(r3.yyyy);
            r3.y = asuint((fxo_shader_fxo_precise_9696)).y;
            r3.x = asuint((saturate(dot(asfloat(r3.xzwx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).x;
            r3.x = asuint((log2(asfloat(r3.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_10012 = asfloat(r1.xxxx) * asfloat(r3.xxxx);
            r1.x = asuint((fxo_shader_fxo_precise_10012)).x;
            r1.x = asuint((exp2(asfloat(r1.xxxx)))).x;
            precise float4 fxo_shader_fxo_precise_10179 = asfloat(r1.xxxx) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xxyz;
            r3.xzw = asuint((fxo_shader_fxo_precise_10179)).xzw;
            precise float4 fxo_shader_fxo_precise_10442 = mad(asfloat(r1.yyyy), asfloat(r1.zzzz), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
            r1.x = asuint((fxo_shader_fxo_precise_10442)).x;
            r1.x = asuint((max(asfloat(r1.xxxx), (0.0f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_10789 = asfloat(r1.xxxx) * asfloat(r2.zzzz);
            r1.x = asuint((fxo_shader_fxo_precise_10789)).x;
            r1.x = asuint((exp2((-asfloat(r1.xxxx))))).x;
            r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_11018 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.x = asuint((fxo_shader_fxo_precise_11018)).x;
            precise float4 fxo_shader_fxo_precise_11136 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_11136)).z;
            precise float4 fxo_shader_fxo_precise_11254 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
            r1.x = asuint((fxo_shader_fxo_precise_11254)).x;
            precise float4 fxo_shader_fxo_precise_11396 = asfloat(r1.xxxx) * asfloat(r3.xxzw);
            r3.xzw = asuint((fxo_shader_fxo_precise_11396)).xzw;
            r1.x = asuint((exp2((-asfloat(r3.yyyy))))).x;
            r1.x = asuint((min(asfloat(r1.xxxx), (1.0f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_11629 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.x = asuint((fxo_shader_fxo_precise_11629)).x;
            precise float4 fxo_shader_fxo_precise_11747 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_11747)).z;
            precise float4 fxo_shader_fxo_precise_11865 = mad(asfloat(r0.wwww), asfloat(r1.zzzz), asfloat(r1.xxxx));
            r0.w = asuint((fxo_shader_fxo_precise_11865)).w;
            precise float4 fxo_shader_fxo_precise_12007 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r3.xzwx));
            r3.xyz = asuint((fxo_shader_fxo_precise_12007)).xyz;
            precise float4 fxo_shader_fxo_precise_12268 = asfloat(r3.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
            r3.xyz = asuint((fxo_shader_fxo_precise_12268)).xyz;
            precise float4 fxo_shader_fxo_precise_12535 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
            r3.w = asuint((fxo_shader_fxo_precise_12535)).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_3559 = asfloat(r0.xzxz) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w).xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_3559)).xyzw;
            precise float4 fxo_shader_fxo_precise_3781 = saturate(asfloat(r3.xyzw) * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w).xyzw);
            r3.xyzw = asuint((fxo_shader_fxo_precise_3781)).xyzw;
            r2.xy = asuint((max(asfloat(r3.ywyy), asfloat(r3.xzxx)))).xy;
            r1.z = asuint((max(asfloat(r2.yyyy), asfloat(r2.xxxx)))).z;
            precise float4 fxo_shader_fxo_precise_4140 = mad((-asfloat(r0.yyyy)), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
            r2.x = asuint((fxo_shader_fxo_precise_4140)).x;
            precise float4 fxo_shader_fxo_precise_4420 = saturate(asfloat(r2.xxxx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww);
            r2.x = asuint((fxo_shader_fxo_precise_4420)).x;
            precise float4 fxo_shader_fxo_precise_4691 = asfloat(r1.zzzz) * asfloat(r2.xxxx);
            r1.z = asuint((fxo_shader_fxo_precise_4691)).z;
            r0.w = (r0.wwww & r1.zzzz).w;
            r1.z = asuint((max(float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).wwww, (1e-04f).xxxx))).z;
            precise float4 fxo_shader_fxo_precise_5040 = asfloat(r0.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
            r2.xyz = asuint((fxo_shader_fxo_precise_5040)).xyz;
            r3.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).x;
            r3.y = asuint((rsqrt(asfloat(r3.xxxx)))).y;
            precise float4 fxo_shader_fxo_precise_5345 = asfloat(r2.xyzx) * asfloat(r3.yyyy);
            r4.xyz = asuint((fxo_shader_fxo_precise_5345)).xyz;
            r2.x = asuint((asfloat(((0.001f).xxxx < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).x;
            r2.x = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r2.yyyy) : (0.001f).xxxx)).x;
            precise float4 fxo_shader_fxo_precise_5645 = asfloat(r2.xxxx) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy;
            r2.x = asuint((fxo_shader_fxo_precise_5645)).x;
            r2.y = asuint((exp2((-asfloat(r2.xxxx))))).y;
            precise float4 fxo_shader_fxo_precise_5992 = (-asfloat(r2.yyyy)) + (1.0f).xxxx;
            r2.y = asuint((fxo_shader_fxo_precise_5992)).y;
            precise float4 fxo_shader_fxo_precise_6108 = asfloat(r2.yyyy) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx;
            r2.y = asuint((fxo_shader_fxo_precise_6108)).y;
            precise float4 fxo_shader_fxo_precise_6297 = asfloat(r2.yyyy) / asfloat(r2.xxxx);
            r2.x = asuint((fxo_shader_fxo_precise_6297)).x;
            precise float4 fxo_shader_fxo_precise_6415 = mad(asfloat(r3.xxxx), asfloat(r3.yyyy), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
            r2.y = asuint((fxo_shader_fxo_precise_6415)).y;
            r2.y = asuint((max(asfloat(r2.yyyy), (0.0f).xxxx))).y;
            precise float4 fxo_shader_fxo_precise_6796 = asfloat(r2.yyyy) * asfloat(r2.xxxx);
            r2.y = asuint((fxo_shader_fxo_precise_6796)).y;
            r2.z = asuint((saturate(dot(asfloat(r4.xyzx).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx))).z;
            r2.z = asuint((log2(asfloat(r2.zzzz)))).z;
            precise float4 fxo_shader_fxo_precise_7112 = asfloat(r1.zzzz) * asfloat(r2.zzzz);
            r1.z = asuint((fxo_shader_fxo_precise_7112)).z;
            r1.z = asuint((exp2(asfloat(r1.zzzz)))).z;
            precise float4 fxo_shader_fxo_precise_7277 = asfloat(r1.zzzz) * float4(g_fogParams.m_scatterColorSunExp.x, g_fogParams.m_scatterColorSunExp.y, g_fogParams.m_scatterColorSunExp.z, g_fogParams.m_scatterColorSunExp.w).xyzx;
            r4.xyz = asuint((fxo_shader_fxo_precise_7277)).xyz;
            precise float4 fxo_shader_fxo_precise_7538 = mad(asfloat(r3.xxxx), asfloat(r3.yyyy), (-float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).xxxx));
            r1.z = asuint((fxo_shader_fxo_precise_7538)).z;
            r1.z = asuint((max(asfloat(r1.zzzz), (0.0f).xxxx))).z;
            precise float4 fxo_shader_fxo_precise_7883 = asfloat(r1.zzzz) * asfloat(r2.xxxx);
            r1.z = asuint((fxo_shader_fxo_precise_7883)).z;
            r1.z = asuint((exp2((-asfloat(r1.zzzz))))).z;
            r1.z = asuint((min(asfloat(r1.zzzz), (1.0f).xxxx))).z;
            precise float4 fxo_shader_fxo_precise_8110 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_8110)).z;
            precise float4 fxo_shader_fxo_precise_8226 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
            r2.x = asuint((fxo_shader_fxo_precise_8226)).x;
            precise float4 fxo_shader_fxo_precise_8342 = mad(asfloat(r0.wwww), asfloat(r2.xxxx), asfloat(r1.zzzz));
            r1.z = asuint((fxo_shader_fxo_precise_8342)).z;
            precise float4 fxo_shader_fxo_precise_8482 = asfloat(r1.zzzz) * asfloat(r4.xxyz);
            r3.yzw = asuint((fxo_shader_fxo_precise_8482)).yzw;
            r1.z = asuint((exp2((-asfloat(r2.yyyy))))).z;
            r1.z = asuint((min(asfloat(r1.zzzz), (1.0f).xxxx))).z;
            precise float4 fxo_shader_fxo_precise_8713 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
            r1.z = asuint((fxo_shader_fxo_precise_8713)).z;
            precise float4 fxo_shader_fxo_precise_8829 = (-asfloat(r1.zzzz)) + (1.0f).xxxx;
            r2.x = asuint((fxo_shader_fxo_precise_8829)).x;
            precise float4 fxo_shader_fxo_precise_8945 = mad(asfloat(r0.wwww), asfloat(r2.xxxx), asfloat(r1.zzzz));
            r0.w = asuint((fxo_shader_fxo_precise_8945)).w;
            precise float4 fxo_shader_fxo_precise_9085 = mad(float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx, asfloat(r0.wwww), asfloat(r3.yzwy));
            r2.xyz = asuint((fxo_shader_fxo_precise_9085)).xyz;
            precise float4 fxo_shader_fxo_precise_9344 = asfloat(r2.xyzx) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy;
            r4.xyz = asuint((fxo_shader_fxo_precise_9344)).xyz;
            precise float4 fxo_shader_fxo_precise_9609 = mad((-asfloat(r0.wwww)), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
            r4.w = asuint((fxo_shader_fxo_precise_9609)).w;
        }
    }
    if (asuint((float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).wwww).x) != 0u) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r0.w = asuint((sqrt(asfloat(r1.yyyy)))).w;
                precise float4 fxo_shader_fxo_precise_14539 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_14539)).w;
                precise float4 fxo_shader_fxo_precise_14820 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                r1.xyz = asuint((fxo_shader_fxo_precise_14820)).xyz;
                precise float4 fxo_shader_fxo_precise_15063 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_15063)).xyz;
                precise float4 fxo_shader_fxo_precise_15328 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_15328)).xyz;
                precise float4 fxo_shader_fxo_precise_15593 = asfloat(r0.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                r0.xyz = asuint((fxo_shader_fxo_precise_15593)).xyz;
                precise float4 fxo_shader_fxo_precise_15836 = asfloat(r0.xyxx) / asfloat(r0.zzzz);
                r0.xy = asuint((fxo_shader_fxo_precise_15836)).xy;
                precise float4 fxo_shader_fxo_precise_15966 = saturate(mad(asfloat(r0.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                r0.xy = asuint((fxo_shader_fxo_precise_15966)).xy;
                r1.x = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).x;
                precise float4 fxo_shader_fxo_precise_16370 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_16370)).w;
                precise float4 fxo_shader_fxo_precise_16498 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_16498)).w;
                precise float4 fxo_shader_fxo_precise_16703 = asfloat(r0.wwww) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_16703)).w;
            }
            else {
                r0.w = asuint((sqrt(asfloat(r1.yyyy)))).w;
                precise float4 fxo_shader_fxo_precise_12944 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_12944)).w;
                precise float4 fxo_shader_fxo_precise_13225 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                r1.xyz = asuint((fxo_shader_fxo_precise_13225)).xyz;
                precise float4 fxo_shader_fxo_precise_13468 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_13468)).xyz;
                precise float4 fxo_shader_fxo_precise_13733 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_13733)).xyz;
                precise float4 fxo_shader_fxo_precise_13998 = asfloat(r0.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                r0.xyz = asuint((fxo_shader_fxo_precise_13998)).xyz;
                precise float4 fxo_shader_fxo_precise_14241 = asfloat(r0.xyxx) / asfloat(r0.zzzz);
                r0.xy = asuint((fxo_shader_fxo_precise_14241)).xy;
                precise float4 fxo_shader_fxo_precise_14371 = saturate(mad(asfloat(r0.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                r0.xy = asuint((fxo_shader_fxo_precise_14371)).xy;
                r1.x = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).x;
                precise float4 fxo_shader_fxo_precise_14775 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_14775)).w;
                precise float4 fxo_shader_fxo_precise_14903 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_14903)).w;
                precise float4 fxo_shader_fxo_precise_15108 = asfloat(r0.wwww) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_15108)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                r0.w = asuint((sqrt(asfloat(r1.yyyy)))).w;
                precise float4 fxo_shader_fxo_precise_13068 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_13068)).w;
                precise float4 fxo_shader_fxo_precise_13349 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                r1.xyz = asuint((fxo_shader_fxo_precise_13349)).xyz;
                precise float4 fxo_shader_fxo_precise_13592 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_13592)).xyz;
                precise float4 fxo_shader_fxo_precise_13857 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r1.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_13857)).xyz;
                precise float4 fxo_shader_fxo_precise_14122 = asfloat(r0.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                r0.xyz = asuint((fxo_shader_fxo_precise_14122)).xyz;
                precise float4 fxo_shader_fxo_precise_14365 = asfloat(r0.xyxx) / asfloat(r0.zzzz);
                r0.xy = asuint((fxo_shader_fxo_precise_14365)).xy;
                precise float4 fxo_shader_fxo_precise_14495 = saturate(mad(asfloat(r0.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                r0.xy = asuint((fxo_shader_fxo_precise_14495)).xy;
                r1.x = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).x;
                precise float4 fxo_shader_fxo_precise_14899 = asfloat(r0.wwww) * asfloat(r1.xxxx);
                r0.w = asuint((fxo_shader_fxo_precise_14899)).w;
                precise float4 fxo_shader_fxo_precise_15027 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_15027)).w;
                precise float4 fxo_shader_fxo_precise_15232 = asfloat(r0.wwww) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_15232)).w;
            }
            else {
                r0.w = asuint((sqrt(asfloat(r3.xxxx)))).w;
                precise float4 fxo_shader_fxo_precise_10140 = asfloat(r0.wwww) / float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_10140)).w;
                precise float4 fxo_shader_fxo_precise_10421 = asfloat(r0.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx;
                r2.xyz = asuint((fxo_shader_fxo_precise_10421)).xyz;
                precise float4 fxo_shader_fxo_precise_10664 = mad(asfloat(r0.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(r2.xyzx));
                r2.xyz = asuint((fxo_shader_fxo_precise_10664)).xyz;
                precise float4 fxo_shader_fxo_precise_10929 = mad(asfloat(r0.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(r2.xyzx));
                r0.xyz = asuint((fxo_shader_fxo_precise_10929)).xyz;
                precise float4 fxo_shader_fxo_precise_11194 = asfloat(r0.xyzx) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx;
                r0.xyz = asuint((fxo_shader_fxo_precise_11194)).xyz;
                precise float4 fxo_shader_fxo_precise_11437 = asfloat(r0.xyxx) / asfloat(r0.zzzz);
                r0.xy = asuint((fxo_shader_fxo_precise_11437)).xy;
                precise float4 fxo_shader_fxo_precise_11567 = saturate(mad(asfloat(r0.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f)));
                r0.xy = asuint((fxo_shader_fxo_precise_11567)).xy;
                r1.z = asuint((float4(asuint(float4(g_volumetricFogParams.fogStart, g_volumetricFogParams.fogDistance, asfloat(g_volumetricFogParams.fogTextureDepth), asfloat(g_volumetricFogParams.fogEnabled)).zzzz)))).z;
                precise float4 fxo_shader_fxo_precise_11971 = asfloat(r0.wwww) * asfloat(r1.zzzz);
                r0.w = asuint((fxo_shader_fxo_precise_11971)).w;
                precise float4 fxo_shader_fxo_precise_12099 = asfloat(r0.wwww) / float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_12099)).w;
                precise float4 fxo_shader_fxo_precise_12304 = asfloat(r0.wwww) + (1.0f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_12304)).w;
            }
        }
        r0.w = asuint((log2(asfloat(r0.wwww)))).w;
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_16877 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_16877)).w;
                precise float4 fxo_shader_fxo_precise_17082 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_17082)).w;
                precise float4 fxo_shader_fxo_precise_17205 = saturate(asfloat(r0.wwww) / asfloat(r1.xxxx));
                r0.z = asuint((fxo_shader_fxo_precise_17205)).z;
            }
            else {
                precise float4 fxo_shader_fxo_precise_15282 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_15282)).w;
                precise float4 fxo_shader_fxo_precise_15487 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_15487)).w;
                precise float4 fxo_shader_fxo_precise_15610 = saturate(asfloat(r0.wwww) / asfloat(r1.xxxx));
                r0.z = asuint((fxo_shader_fxo_precise_15610)).z;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_15406 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_15406)).w;
                precise float4 fxo_shader_fxo_precise_15611 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_15611)).w;
                precise float4 fxo_shader_fxo_precise_15734 = saturate(asfloat(r0.wwww) / asfloat(r1.xxxx));
                r0.z = asuint((fxo_shader_fxo_precise_15734)).z;
            }
            else {
                precise float4 fxo_shader_fxo_precise_12478 = asfloat(r0.wwww) * float4(g_volumetricFogParams.curveCConst, g_volumetricFogParams.curvePConst, 0.0f, 0.0f).yyyy;
                r0.w = asuint((fxo_shader_fxo_precise_12478)).w;
                precise float4 fxo_shader_fxo_precise_12683 = asfloat(r0.wwww) * (1.0000002f).xxxx;
                r0.w = asuint((fxo_shader_fxo_precise_12683)).w;
                precise float4 fxo_shader_fxo_precise_12806 = saturate(asfloat(r0.wwww) / asfloat(r1.zzzz));
                r0.z = asuint((fxo_shader_fxo_precise_12806)).z;
            }
        }
        r0.xyzw = asuint((g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r0.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_17493 = mad(asfloat(r3.xyzx), asfloat(r0.wwww), asfloat(r0.xyzx));
                r3.xyz = asuint((fxo_shader_fxo_precise_17493)).xyz;
                precise float4 fxo_shader_fxo_precise_17647 = asfloat(r0.wwww) * asfloat(r3.wwww);
                r3.w = asuint((fxo_shader_fxo_precise_17647)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_15898 = mad(asfloat(r3.xyzx), asfloat(r0.wwww), asfloat(r0.xyzx));
                r3.xyz = asuint((fxo_shader_fxo_precise_15898)).xyz;
                precise float4 fxo_shader_fxo_precise_16052 = asfloat(r0.wwww) * asfloat(r3.wwww);
                r3.w = asuint((fxo_shader_fxo_precise_16052)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_16022 = mad(asfloat(r3.xyzx), asfloat(r0.wwww), asfloat(r0.xyzx));
                r3.xyz = asuint((fxo_shader_fxo_precise_16022)).xyz;
                precise float4 fxo_shader_fxo_precise_16176 = asfloat(r0.wwww) * asfloat(r3.wwww);
                r3.w = asuint((fxo_shader_fxo_precise_16176)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_13094 = mad(asfloat(r4.xyzx), asfloat(r0.wwww), asfloat(r0.xyzx));
                r4.xyz = asuint((fxo_shader_fxo_precise_13094)).xyz;
                precise float4 fxo_shader_fxo_precise_13248 = asfloat(r0.wwww) * asfloat(r4.wwww);
                r4.w = asuint((fxo_shader_fxo_precise_13248)).w;
            }
        }
    }
    r0.x = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx) ? 0xffffffffu : 0u))).x;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_17989 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
            r4.xyz = asuint((fxo_shader_fxo_precise_17989)).xyz;
            precise float4 fxo_shader_fxo_precise_18341 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
            r4.w = asuint((fxo_shader_fxo_precise_18341)).w;
            o4.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r4.xyzw) : asfloat(r3.xyzw)).xyzw;
            o0.xyw = (asfloat(r2.xyxw)).xyw;
            o3.w = (asfloat(r1.wwww)).w;
            o2.z = (asfloat(r2.wwww)).z;
        }
        else {
            precise float4 fxo_shader_fxo_precise_16394 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
            r4.xyz = asuint((fxo_shader_fxo_precise_16394)).xyz;
            precise float4 fxo_shader_fxo_precise_16746 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
            r4.w = asuint((fxo_shader_fxo_precise_16746)).w;
            o4.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r4.xyzw) : asfloat(r3.xyzw)).xyzw;
            o0.xyw = (asfloat(r2.xyxw)).xyw;
            o3.w = (asfloat(r1.wwww)).w;
            o2.z = (asfloat(r2.wwww)).z;
        }
    }
    else {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_16518 = mad(asfloat(r3.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
            r4.xyz = asuint((fxo_shader_fxo_precise_16518)).xyz;
            precise float4 fxo_shader_fxo_precise_16870 = asfloat(r3.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
            r4.w = asuint((fxo_shader_fxo_precise_16870)).w;
            o4.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r4.xyzw) : asfloat(r3.xyzw)).xyzw;
            o0.xyw = (asfloat(r2.xyxw)).xyw;
            o3.w = (asfloat(r1.wwww)).w;
            o2.z = (asfloat(r2.wwww)).z;
        }
        else {
            precise float4 fxo_shader_fxo_precise_13590 = mad(asfloat(r4.xyzx), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
            r3.xyz = asuint((fxo_shader_fxo_precise_13590)).xyz;
            precise float4 fxo_shader_fxo_precise_13942 = asfloat(r4.wwww) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww;
            r3.w = asuint((fxo_shader_fxo_precise_13942)).w;
            o4.xyzw = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r3.xyzw) : asfloat(r4.xyzw)).xyzw;
            o0.xyw = (asfloat(r1.xyxw)).xyw;
            o3.w = (asfloat(r2.wwww)).w;
            o2.z = (asfloat(r1.wwww)).z;
        }
    }
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyzw;
    output.texcoord1 = o2.xy;
    output.texcoord4 = o2.z;
    output.texcoord2 = o3.xyzw;
    output.texcoord3 = o4.xyzw;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool fxo_selection0)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xyzw = input.texcoord0;
    v2.xy = input.texcoord1;
    v2.z = input.texcoord4;
    v3.xyzw = input.texcoord2;
    v4.xyzw = input.texcoord3;

    precise float4 fxo_shader_fxo_precise_0 = v0.xyxx * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz;
    r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
    r0.xyzw = asuint((tex2Dlod(g_hierarchicalZMapSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_268 = mad(abs(asfloat(r0.xxxx)), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx, (-v2.zzzz));
    r0.x = asuint((fxo_shader_fxo_precise_268)).x;
    r0.y = asuint((max(float4(softFactor, fadeMinDistance, fadeMaxDistance, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u)).xxxx, (1e-04f).xxxx))).y;
    precise float4 fxo_shader_fxo_precise_624 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_624)).y;
    precise float4 fxo_shader_fxo_precise_750 = saturate(asfloat(r0.yyyy) * asfloat(r0.xxxx));
    r0.x = asuint((fxo_shader_fxo_precise_750)).x;
    precise float4 fxo_shader_fxo_precise_876 = v2.zzzz + (-float4(softFactor, fadeMinDistance, fadeMaxDistance, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u)).yyyy);
    r0.y = asuint((fxo_shader_fxo_precise_876)).y;
    precise float4 fxo_shader_fxo_precise_1080 = (-float4(softFactor, fadeMinDistance, fadeMaxDistance, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u)).yyyy) + float4(softFactor, fadeMinDistance, fadeMaxDistance, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u)).zzzz;
    r0.z = asuint((fxo_shader_fxo_precise_1080)).z;
    precise float4 fxo_shader_fxo_precise_1389 = saturate(asfloat(r0.yyyy) / asfloat(r0.zzzz));
    r0.y = asuint((fxo_shader_fxo_precise_1389)).y;
    precise float4 fxo_shader_fxo_precise_1517 = saturate(asfloat(r0.yyyy) + float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).xxxx);
    r0.y = asuint((fxo_shader_fxo_precise_1517)).y;
    precise float4 fxo_shader_fxo_precise_1744 = asfloat(r0.yyyy) * v3.wwww;
    r0.y = asuint((fxo_shader_fxo_precise_1744)).y;
    if (fxo_selection0 == false) {
        precise float4 fxo_shader_fxo_precise_1853 = asfloat(r0.xxxx) * asfloat(r0.yyyy);
        r0.x = asuint((fxo_shader_fxo_precise_1853)).x;
    }
    r1.xyzw = asuint((tex2D(distortionSampler, v2.xyxx.xy).xyzw)).xyzw;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_1925 = mad(asfloat(r1.xxxy), v1.zzzw, v1.xxxy);
        r0.zw = asuint((fxo_shader_fxo_precise_1925)).zw;
        r1.xyzw = asuint((tex2D(diffuseSampler, asfloat(r0.zwzz).xy).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_2127 = mad(asfloat(r0.yyyy), asfloat(r0.xxxx), asfloat(r1.wwww));
        r0.x = asuint((fxo_shader_fxo_precise_2127)).x;
        r0.yzw = asuint((log2(asfloat(r1.xxyz)))).yzw;
        precise float4 fxo_shader_fxo_precise_2318 = asfloat(r0.yyzw) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
        r0.yzw = asuint((fxo_shader_fxo_precise_2318)).yzw;
        r0.yzw = asuint((exp2(asfloat(r0.yyzw)))).yzw;
        precise float4 fxo_shader_fxo_precise_2570 = asfloat(r0.yyzw) * v3.xxyz;
        r0.yzw = asuint((fxo_shader_fxo_precise_2570)).yzw;
        precise float4 fxo_shader_fxo_precise_2683 = asfloat(r0.xxxx) + (-1.0f).xxxx;
        r0.x = asuint((fxo_shader_fxo_precise_2683)).x;
        precise float4 fxo_shader_fxo_precise_2795 = saturate(asfloat(r0.xxxx) * float4(alphaFadeAmountFresnel.x, alphaFadeAmountFresnel.y, alphaFadeAmountFresnel.z, alphaFadeAmountFresnel.w).yyyy);
        o0.w = (fxo_shader_fxo_precise_2795).w;
        r0.x = asuint((asuint(float4(softFactor, fadeMinDistance, fadeMaxDistance, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u)).wwww) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).x;
        precise float4 fxo_shader_fxo_precise_3282 = asfloat(r0.xxxx) * asfloat(r0.yzwy);
        r0.xyz = asuint((fxo_shader_fxo_precise_3282)).xyz;
        precise float4 fxo_shader_fxo_precise_3404 = mad(asfloat(r0.xyzx), v4.wwww, v4.xyzx);
        o0.xyz = (fxo_shader_fxo_precise_3404).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_2043 = mad(asfloat(r1.xxyx), v1.zzwz, v1.xxyx);
        r0.yz = asuint((fxo_shader_fxo_precise_2043)).yz;
        r1.xyzw = asuint((tex2D(diffuseSampler, asfloat(r0.yzyy).xy).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_2245 = saturate(asfloat(r0.xxxx) * asfloat(r1.wwww));
        o0.w = (fxo_shader_fxo_precise_2245).w;
        r0.xyz = asuint((log2(asfloat(r1.xyzx)))).xyz;
        precise float4 fxo_shader_fxo_precise_2416 = asfloat(r0.xyzx) * float4(g_gammaCorrection.x, g_gammaCorrection.y, g_gammaCorrection.z, g_gammaCorrection.w).xxxx;
        r0.xyz = asuint((fxo_shader_fxo_precise_2416)).xyz;
        r0.xyz = asuint((exp2(asfloat(r0.xyzx)))).xyz;
        precise float4 fxo_shader_fxo_precise_2668 = asfloat(r0.xyzx) * v3.xyzx;
        r0.xyz = asuint((fxo_shader_fxo_precise_2668)).xyz;
        r0.w = asuint((asuint(float4(softFactor, fadeMinDistance, fadeMaxDistance, asfloat((g_enableEnvMultiplier) ? 0xffffffffu : 0u)).wwww) != 0u ? float4(g_envLumMultipliers.x, g_envLumMultipliers.y, g_envLumMultipliers.z, g_envLumMultipliers.w).xxxx : (1.0f).xxxx)).w;
        precise float4 fxo_shader_fxo_precise_3049 = asfloat(r0.wwww) * asfloat(r0.xyzx);
        r0.xyz = asuint((fxo_shader_fxo_precise_3049)).xyz;
        precise float4 fxo_shader_fxo_precise_3171 = mad(asfloat(r0.xyzx), v4.wwww, v4.xyzx);
        o0.xyz = (fxo_shader_fxo_precise_3171).xyz;
    }
    output.sv_target0 = o0.xyzw;
    return output;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; int skinned = 0; int instanced = 0; int dualUV = 0; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ((srcBlend == 1) ? ZERO : ((srcBlend == 2) ? ONE : ((srcBlend == 3) ? SRC_COLOR : ((srcBlend == 4) ? INV_SRC_COLOR : ((srcBlend == 5) ? SRC_ALPHA : ((srcBlend == 6) ? INV_SRC_ALPHA : ((srcBlend == 7) ? DEST_ALPHA : ((srcBlend == 8) ? INV_DEST_ALPHA : ((srcBlend == 9) ? DEST_COLOR : ((srcBlend == 10) ? INV_DEST_COLOR : SRC_ALPHA_SAT))))))))));
            DestBlend = ((destBlend == 1) ? ZERO : ((destBlend == 2) ? ONE : ((destBlend == 3) ? SRC_COLOR : ((destBlend == 4) ? INV_SRC_COLOR : ((destBlend == 5) ? SRC_ALPHA : ((destBlend == 6) ? INV_SRC_ALPHA : ((destBlend == 7) ? DEST_ALPHA : ((destBlend == 8) ? INV_DEST_ALPHA : ((destBlend == 9) ? DEST_COLOR : ((destBlend == 10) ? INV_DEST_COLOR : SRC_ALPHA_SAT))))))))));
            BlendOp = ADD;
            SrcBlendAlpha = ((srcBlend == 1) ? ZERO : ((srcBlend == 2) ? ONE : ((srcBlend == 3) ? SRC_ALPHA : ((srcBlend == 4) ? INV_SRC_ALPHA : ((srcBlend == 5) ? SRC_ALPHA : ((srcBlend == 6) ? INV_SRC_ALPHA : ((srcBlend == 7) ? DEST_ALPHA : ((srcBlend == 8) ? INV_DEST_ALPHA : ((srcBlend == 9) ? DEST_ALPHA : ((srcBlend == 10) ? INV_DEST_ALPHA : SRC_ALPHA_SAT))))))))));
            DestBlendAlpha = ((destBlend == 1) ? ZERO : ((destBlend == 2) ? ONE : ((destBlend == 3) ? SRC_ALPHA : ((destBlend == 4) ? INV_SRC_ALPHA : ((destBlend == 5) ? SRC_ALPHA : ((destBlend == 6) ? INV_SRC_ALPHA : ((destBlend == 7) ? DEST_ALPHA : ((destBlend == 8) ? INV_DEST_ALPHA : ((destBlend == 9) ? DEST_ALPHA : ((destBlend == 10) ? INV_DEST_ALPHA : SRC_ALPHA_SAT))))))))));
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = ((doubleSided) ? NONE : CCW);
            FillMode = ((g_useWireFrame) ? WIREFRAME : SOLID);
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(alphaFreshnelEnable, enableLighting);
        PixelShader = compile ps_4_0 fxo_entry1(alphaAdditiveEnable);
    }
}

