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
uint g_fresnelPower < int exposed = 1; string groupName = "Shading Settings.Alpha Fresnel"; string name = "Fresnel Power"; string control = "Slider"; float4 range = {0, 5, 1, 2}; >;
float4 g_phaseUVSpeedScale < int exposed = 1; string groupName = "Shading Settings.Distortion Map.Distortion Animation.Animation map"; string xyName = "UV Speed"; string xyDesc = "Animation Map scrolling speed. Scrolling is enabled when Use Time checkbox is checked.
Set it up regarding texture UV axes"; string zwName = "UV Scale"; string zwDesc = "Animation Map scale, i. e. animation pattern granularity. Set it up regarding texture UV axes"; >;
float4 g_distortionUVSpeedAmount < int exposed = 1; string groupName = "Shading Settings.Distortion Map"; string xyName = "UV Speed"; string xyDesc = "Distortion Map scrolling speed. Scrolling is enabled when Use Time checkbox is checked.
Set it up regarding texture UV axes"; string zwName = "Distortion Amount"; string zwDesc = "How significant is the influence of the Distortion Map.
Set it up regarding texture UV axes"; >;
float4 g_distortionUVScale < int exposed = 1; string groupName = "Shading Settings.Distortion Map"; string xyName = "UV Scale"; string xyDesc = "Distortion Map scale, i. e. distortion pattern granularity. Set it up regarding texture UV axes"; >;
float g_effectPower < int exposed = 1; string groupName = "Shading Settings"; string name = "Effect Power"; string desc = "How significant is the overall shimmer effect"; >;
float g_distortionNormalAmount < int exposed = 1; string groupName = "Shading Settings.Other"; string name = "Model Normal Amount"; string desc = "Controls model normal influence"; >;
float4 g_distortionFrames < int exposed = 1; string groupName = "Shading Settings.Distortion Map.Distortion Animation"; string xyName = "Offset Frames"; string xyDesc = "In fact, Distortion Map is sampled not once, but twice. Let's call these two samples Frames.
After sampling Frames are blended depending on the various factors. This property controls
how Frames are spread across the overall texture relative to each other. Set it up regarding
texture UV axes"; string zwName = "Distance Frames"; string zwDesc = "In fact, Distortion Map is sampled not once, but twice. Let's call these two samples Frames.
After sampling Frames are blended depending on the various factors. This property controls
how every pair of Frames is spread across the overall texture relative to the previous pair
of frames used within last rendered frame. Set it up regarding texture UV axes"; >;
float g_distortionFrequency < int exposed = 1; string groupName = "Shading Settings.Distortion Map.Distortion Animation"; string name = "Frequency"; >;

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
selection bool g_alphaFresnelEnable < int exposed = 1; string groupName = "Shading Settings.Alpha Fresnel"; string name = "Enable"; > = false : [true, false];
selection bool g_useTime < int exposed = 1; string groupName = "Shading Settings.Other"; string name = "Use Time"; string desc = "If unchecked, distortion effect is static. Otherwise, it's been animated using application time."; > = true : [true, false];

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
Texture2D g_fresnelMap < int exposed = 1; string groupName = "Shading Settings.Alpha Fresnel"; string name = "Fresnel Map"; string desc = "Gradient used as a fresnel ramp texture. Controls how model edges fall off into the background color.
Resulting effect depends on the viewing angle. Leftmost side of the texture controls the effect for
viewing angle equal to 90 degrees. Rightmost side of the texture controls the effect for viewing angle
equal to 0 degrees.

Texture is rectangular: ~128 x 4 px.
Should be saved in HDR format [saving parameteres for Photoshop: (32f 32f 32f 32f RGBA 128 bbp floating point)]"; >;
Texture2D g_phaseMap < int exposed = 1; string groupName = "Shading Settings.Distortion Map.Distortion Animation.Animation map"; string name = "Animation Map"; string desc = "When scrolling enabled by Use Time checkbox Distortion Map is scrolled in a very continuos, smooth way.
Animation Map is the approach that the one may use in order to bring discontinuity or even discreteness
in this process. Values from Animation Map will be used as modifiers added to the texture coordinates
calculated for Distortion Map sampling.

Only G-channel is used.
Better to use DXT1 (BC1) compression"; >;
Texture2D g_distortionMap < int exposed = 1; string groupName = "Shading Settings.Distortion Map"; string name = "Distortion Map"; string desc = "Distortion Map is used as a source of values applied to the texture coordinates used
for sampling color buffer during tone mapping step. So after post processing is
finished colors will be distorted according to the pattern from Distortion Map in the
area where shimmer material was used"; >;

SamplerState SS_FILTER_AUTO_ADDRESS_AUTO_shared {
        AddressU = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressV = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressW = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
};
sampler g_fresnelMapSampler = sampler_state
{
    Texture = g_fresnelMap;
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
    float3 position1 : POSITION1;
    float texcoord3 : TEXCOORD3;
    float4 texcoord2 : TEXCOORD2;
    float texcoord4 : TEXCOORD4;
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

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool fxo_selection0)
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

    v0.xyzw = input.position0;
    v1.x = asfloat(input.normal0);
    v2.xy = input.texcoord0;
    v3.xyzw = input.color0;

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
    precise float4 fxo_shader_fxo_precise_1362 = (-asfloat(r0.xyzx)) + float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_1362)).xyz;
    precise float4 fxo_shader_fxo_precise_1542 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
    o0.xyzw = (fxo_shader_fxo_precise_1542).xyzw;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_1737 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(g_distortionUVSpeedAmount.x, g_distortionUVSpeedAmount.y, g_distortionUVSpeedAmount.z, g_distortionUVSpeedAmount.w).xyxx, v2.xyxx);
        r1.xy = asuint((fxo_shader_fxo_precise_1737)).xy;
    }
    else {
        precise float4 fxo_shader_fxo_precise_1737 = v2.xyxx + float4(g_distortionUVSpeedAmount.x, g_distortionUVSpeedAmount.y, g_distortionUVSpeedAmount.z, g_distortionUVSpeedAmount.w).xyxx;
        r1.xy = asuint((fxo_shader_fxo_precise_1737)).xy;
    }
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_2016 = asfloat(r1.xyxx) * float4(g_distortionUVScale.x, g_distortionUVScale.y, g_distortionUVScale.z, g_distortionUVScale.w).xyxx;
        o1.xy = (fxo_shader_fxo_precise_2016).xy;
        precise float4 fxo_shader_fxo_precise_2215 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(g_phaseUVSpeedScale.x, g_phaseUVSpeedScale.y, g_phaseUVSpeedScale.z, g_phaseUVSpeedScale.w).xyxx, v2.xyxx);
        r1.xy = asuint((fxo_shader_fxo_precise_2215)).xy;
        precise float4 fxo_shader_fxo_precise_2470 = asfloat(r1.xxxy) * float4(g_phaseUVSpeedScale.x, g_phaseUVSpeedScale.y, g_phaseUVSpeedScale.z, g_phaseUVSpeedScale.w).zzzw;
        o1.zw = (fxo_shader_fxo_precise_2470).zw;
    }
    else {
        precise float4 fxo_shader_fxo_precise_1959 = asfloat(r1.xyxx) * float4(g_distortionUVScale.x, g_distortionUVScale.y, g_distortionUVScale.z, g_distortionUVScale.w).xyxx;
        o1.xy = (fxo_shader_fxo_precise_1959).xy;
        precise float4 fxo_shader_fxo_precise_2158 = v2.xyxx + float4(g_phaseUVSpeedScale.x, g_phaseUVSpeedScale.y, g_phaseUVSpeedScale.z, g_phaseUVSpeedScale.w).xyxx;
        r1.xy = asuint((fxo_shader_fxo_precise_2158)).xy;
        precise float4 fxo_shader_fxo_precise_2356 = asfloat(r1.xxxy) * float4(g_phaseUVSpeedScale.x, g_phaseUVSpeedScale.y, g_phaseUVSpeedScale.z, g_phaseUVSpeedScale.w).zzzw;
        o1.zw = (fxo_shader_fxo_precise_2356).zw;
    }
    r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
    r1.x = asuint((rsqrt(asfloat(r0.wwww)))).x;
    r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_2841 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.wwww);
        r0.w = asuint((fxo_shader_fxo_precise_2841)).w;
        precise float4 fxo_shader_fxo_precise_2969 = asfloat(r0.xyzx) * asfloat(r1.xxxx);
        r0.xyz = asuint((fxo_shader_fxo_precise_2969)).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_2727 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.wwww);
        r0.w = asuint((fxo_shader_fxo_precise_2727)).w;
        precise float4 fxo_shader_fxo_precise_2855 = asfloat(r0.xyzx) * asfloat(r1.xxxx);
        r0.xyz = asuint((fxo_shader_fxo_precise_2855)).xyz;
    }
    r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
    r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
    r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
    r1.yz = asuint((float4(r1.xxyx))).yz;
    r1.w = (asuint(v1.xxxx) & (255u).xxxx).w;
    r1.x = asuint((float4(r1.wwww))).x;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_3380 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        r1.xyz = asuint((fxo_shader_fxo_precise_3380)).xyz;
        precise float4 fxo_shader_fxo_precise_3546 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
        r2.xyz = asuint((fxo_shader_fxo_precise_3546)).xyz;
        precise float4 fxo_shader_fxo_precise_3723 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
        r1.xyw = asuint((fxo_shader_fxo_precise_3723)).xyw;
        precise float4 fxo_shader_fxo_precise_3922 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
        r1.xyz = asuint((fxo_shader_fxo_precise_3922)).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_3266 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        r1.xyz = asuint((fxo_shader_fxo_precise_3266)).xyz;
        precise float4 fxo_shader_fxo_precise_3432 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
        r2.xyz = asuint((fxo_shader_fxo_precise_3432)).xyz;
        precise float4 fxo_shader_fxo_precise_3609 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
        r1.xyw = asuint((fxo_shader_fxo_precise_3609)).xyw;
        precise float4 fxo_shader_fxo_precise_3808 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
        r1.xyz = asuint((fxo_shader_fxo_precise_3808)).xyz;
    }
    r1.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
    r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_4246 = asfloat(r1.wwww) * asfloat(r1.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_4246)).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_4132 = asfloat(r1.wwww) * asfloat(r1.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_4132)).xyz;
    }
    r0.x = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_4445 = (-abs(asfloat(r0.xxxx))) + (1.0f).xxxx;
        r0.x = asuint((fxo_shader_fxo_precise_4445)).x;
    }
    else {
        precise float4 fxo_shader_fxo_precise_4331 = (-abs(asfloat(r0.xxxx))) + (1.0f).xxxx;
        r0.x = asuint((fxo_shader_fxo_precise_4331)).x;
    }
    r0.y = asuint((log2(asfloat(r0.xxxx)))).y;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_4613 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
        o2.w = (fxo_shader_fxo_precise_4613).w;
    }
    else {
        precise float4 fxo_shader_fxo_precise_4499 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
        o2.w = (fxo_shader_fxo_precise_4499).w;
    }
    r0.x = asuint((float4(asuint(float4(asfloat(g_fresnelPower), 0.0f, 0.0f, 0.0f).xxxx)))).x;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_4816 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_4816)).x;
    }
    else {
        precise float4 fxo_shader_fxo_precise_4702 = asfloat(r0.yyyy) * asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_4702)).x;
    }
    r0.x = asuint((exp2(asfloat(r0.xxxx)))).x;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_4981 = asfloat(r1.yyyy) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx;
        r2.xyz = asuint((fxo_shader_fxo_precise_4981)).xyz;
        precise float4 fxo_shader_fxo_precise_5166 = mad(asfloat(r1.xxxx), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyxz, asfloat(r2.xyxz));
        r1.xyw = asuint((fxo_shader_fxo_precise_5166)).xyw;
        precise float4 fxo_shader_fxo_precise_5373 = mad(asfloat(r1.zzzz), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(r1.xywx));
        r1.xyz = asuint((fxo_shader_fxo_precise_5373)).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_4867 = asfloat(r1.yyyy) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xyzx;
        r2.xyz = asuint((fxo_shader_fxo_precise_4867)).xyz;
        precise float4 fxo_shader_fxo_precise_5052 = mad(asfloat(r1.xxxx), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xyxz, asfloat(r2.xyxz));
        r1.xyw = asuint((fxo_shader_fxo_precise_5052)).xyw;
        precise float4 fxo_shader_fxo_precise_5259 = mad(asfloat(r1.zzzz), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xyzx, asfloat(r1.xywx));
        r1.xyz = asuint((fxo_shader_fxo_precise_5259)).xyz;
    }
    r0.y = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).y;
    r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_5705 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_5705)).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_5591 = asfloat(r0.yyyy) * asfloat(r1.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_5591)).xyz;
    }
    r1.w = asuint(((-asfloat(r1.yyyy)))).w;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_5871 = asfloat(r0.xxxx) * asfloat(r1.xwzx);
        o2.xyz = (fxo_shader_fxo_precise_5871).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_5757 = asfloat(r0.xxxx) * asfloat(r1.xwzx);
        o2.xyz = (fxo_shader_fxo_precise_5757).xyz;
    }
    o3.xyzw = (v3.xyzw).xyzw;
    if (fxo_selection0 == true) {
        precise float4 fxo_shader_fxo_precise_6015 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
        r0.x = asuint((fxo_shader_fxo_precise_6015)).x;
        precise float4 fxo_shader_fxo_precise_6214 = asfloat(r0.xxxx) + asfloat(r0.wwww);
        o4.x = (fxo_shader_fxo_precise_6214).x;
    }
    else {
        precise float4 fxo_shader_fxo_precise_5901 = float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w).wwww;
        r0.x = asuint((fxo_shader_fxo_precise_5901)).x;
        precise float4 fxo_shader_fxo_precise_6100 = asfloat(r0.xxxx) + asfloat(r0.wwww);
        o4.x = (fxo_shader_fxo_precise_6100).x;
    }
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyzw;
    output.position1 = o2.xyz;
    output.texcoord3 = o2.w;
    output.texcoord2 = o3.xyzw;
    output.texcoord4 = o4.x;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool fxo_selection0, uniform bool fxo_selection1)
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
    v2.xyz = input.position1;
    v2.w = input.texcoord3;
    v3.xyzw = input.texcoord2;
    v4.x = input.texcoord4;

    r0.xyzw = asuint((g_phaseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, v1.zwzz.xy).xyzw)).xyzw;
    precise float4 fxo_shader_fxo_precise_101 = asfloat(r0.yyyy) + (-0.5f).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_101)).x;
    if (fxo_selection1 == true) {
        precise float4 fxo_shader_fxo_precise_211 = asfloat(r0.xxxx) + asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_211)).x;
    }
    else {
        precise float4 fxo_shader_fxo_precise_211 = mad(asfloat(r0.xxxx), (2.0f).xxxx, float4(g_distortionFrequency, 0.0f, 0.0f, 0.0f).xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_211)).x;
    }
    if (fxo_selection1 == true) {
        precise float4 fxo_shader_fxo_precise_327 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, float4(g_distortionFrequency, 0.0f, 0.0f, 0.0f).xxxx, asfloat(r0.xxxx));
        r0.x = asuint((fxo_shader_fxo_precise_327)).x;
    }
    r0.y = asuint((floor(asfloat(r0.xxxx)))).y;
    if (fxo_selection1 == true) {
        precise float4 fxo_shader_fxo_precise_584 = mad((-float4(g_distortionFrames.x, g_distortionFrames.y, g_distortionFrames.z, g_distortionFrames.w).xxyx), asfloat(r0.yyyy), v1.xxyx);
        r0.yz = asuint((fxo_shader_fxo_precise_584)).yz;
        precise float4 fxo_shader_fxo_precise_801 = asfloat(r0.yyzy) + float4(g_distortionFrames.x, g_distortionFrames.y, g_distortionFrames.z, g_distortionFrames.w).zzwz;
        r0.yz = asuint((fxo_shader_fxo_precise_801)).yz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_427 = mad((-float4(g_distortionFrames.x, g_distortionFrames.y, g_distortionFrames.z, g_distortionFrames.w).xxyx), asfloat(r0.yyyy), v1.xxyx);
        r0.yz = asuint((fxo_shader_fxo_precise_427)).yz;
        precise float4 fxo_shader_fxo_precise_644 = asfloat(r0.yyzy) + float4(g_distortionFrames.x, g_distortionFrames.y, g_distortionFrames.z, g_distortionFrames.w).zzwz;
        r0.yz = asuint((fxo_shader_fxo_precise_644)).yz;
    }
    r1.xyzw = asuint((g_distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r0.yzyy).xy).xyzw)).xyzw;
    if (fxo_selection1 == true) {
        precise float4 fxo_shader_fxo_precise_1117 = asfloat(r1.xxyx) + float4(0.0f, -0.5f, -0.5f, 0.0f);
        r0.yz = asuint((fxo_shader_fxo_precise_1117)).yz;
        precise float4 fxo_shader_fxo_precise_1247 = asfloat(r0.xxxx) + (-0.5f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_1247)).w;
        precise float4 fxo_shader_fxo_precise_1359 = mad(asfloat(r0.xxxx), (6.283185f).xxxx, (-1.5707963f).xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_1359)).x;
    }
    else {
        precise float4 fxo_shader_fxo_precise_960 = asfloat(r1.xxyx) + float4(0.0f, -0.5f, -0.5f, 0.0f);
        r0.yz = asuint((fxo_shader_fxo_precise_960)).yz;
        precise float4 fxo_shader_fxo_precise_1088 = asfloat(r0.xxxx) + (-0.5f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_1088)).w;
        precise float4 fxo_shader_fxo_precise_1200 = mad(asfloat(r0.xxxx), (6.283185f).xxxx, (-1.5707963f).xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_1200)).x;
    }
    r0.x = asuint((sin(asfloat(r0.xxxx)))).x;
    if (fxo_selection1 == true) {
        precise float4 fxo_shader_fxo_precise_1533 = asfloat(r0.xxxx) + (1.0f).xxxx;
        r0.x = asuint((fxo_shader_fxo_precise_1533)).x;
        precise float4 fxo_shader_fxo_precise_1645 = asfloat(r0.xxxx) * (0.5f).xxxx;
        r0.x = asuint((fxo_shader_fxo_precise_1645)).x;
    }
    else {
        precise float4 fxo_shader_fxo_precise_1374 = asfloat(r0.xxxx) + (1.0f).xxxx;
        r0.x = asuint((fxo_shader_fxo_precise_1374)).x;
        precise float4 fxo_shader_fxo_precise_1486 = asfloat(r0.xxxx) * (0.5f).xxxx;
        r0.x = asuint((fxo_shader_fxo_precise_1486)).x;
    }
    r0.w = asuint((floor(asfloat(r0.wwww)))).w;
    if (fxo_selection1 == true) {
        precise float4 fxo_shader_fxo_precise_1805 = mad((-float4(g_distortionFrames.x, g_distortionFrames.y, g_distortionFrames.z, g_distortionFrames.w).xyxx), asfloat(r0.wwww), v1.xyxx);
        r1.xy = asuint((fxo_shader_fxo_precise_1805)).xy;
    }
    else {
        precise float4 fxo_shader_fxo_precise_1647 = mad((-float4(g_distortionFrames.x, g_distortionFrames.y, g_distortionFrames.z, g_distortionFrames.w).xyxx), asfloat(r0.wwww), v1.xyxx);
        r1.xy = asuint((fxo_shader_fxo_precise_1647)).xy;
    }
    r1.xyzw = asuint((g_distortionMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
    if (fxo_selection1 == true) {
        precise float4 fxo_shader_fxo_precise_2139 = asfloat(r1.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
        r1.xy = asuint((fxo_shader_fxo_precise_2139)).xy;
        precise float4 fxo_shader_fxo_precise_2273 = asfloat(r1.xyxx) + asfloat(r1.xyxx);
        r1.xy = asuint((fxo_shader_fxo_precise_2273)).xy;
        precise float4 fxo_shader_fxo_precise_2393 = mad(asfloat(r0.yyzy), float4(0.0f, 2.0f, 2.0f, 0.0f), (-asfloat(r1.xxyx)));
        r0.yz = asuint((fxo_shader_fxo_precise_2393)).yz;
        precise float4 fxo_shader_fxo_precise_2552 = mad(asfloat(r0.xxxx), asfloat(r0.yzyy), asfloat(r1.xyxx));
        r0.xy = asuint((fxo_shader_fxo_precise_2552)).xy;
        precise float4 fxo_shader_fxo_precise_2694 = v3.wwww * float4(g_distortionUVSpeedAmount.x, g_distortionUVSpeedAmount.y, g_distortionUVSpeedAmount.z, g_distortionUVSpeedAmount.w).zzzw;
        r0.zw = asuint((fxo_shader_fxo_precise_2694)).zw;
        precise float4 fxo_shader_fxo_precise_2916 = asfloat(r0.zwzz) * asfloat(r0.xyxx);
        r0.xy = asuint((fxo_shader_fxo_precise_2916)).xy;
    }
    else {
        precise float4 fxo_shader_fxo_precise_1981 = asfloat(r1.xyxx) + float4(-0.5f, -0.5f, 0.0f, 0.0f);
        r1.xy = asuint((fxo_shader_fxo_precise_1981)).xy;
        precise float4 fxo_shader_fxo_precise_2115 = asfloat(r1.xyxx) + asfloat(r1.xyxx);
        r1.xy = asuint((fxo_shader_fxo_precise_2115)).xy;
        precise float4 fxo_shader_fxo_precise_2235 = mad(asfloat(r0.yyzy), float4(0.0f, 2.0f, 2.0f, 0.0f), (-asfloat(r1.xxyx)));
        r0.yz = asuint((fxo_shader_fxo_precise_2235)).yz;
        precise float4 fxo_shader_fxo_precise_2394 = mad(asfloat(r0.xxxx), asfloat(r0.yzyy), asfloat(r1.xyxx));
        r0.xy = asuint((fxo_shader_fxo_precise_2394)).xy;
        precise float4 fxo_shader_fxo_precise_2536 = v3.wwww * float4(g_distortionUVSpeedAmount.x, g_distortionUVSpeedAmount.y, g_distortionUVSpeedAmount.z, g_distortionUVSpeedAmount.w).zzzw;
        r0.zw = asuint((fxo_shader_fxo_precise_2536)).zw;
        precise float4 fxo_shader_fxo_precise_2758 = asfloat(r0.zwzz) * asfloat(r0.xyxx);
        r0.xy = asuint((fxo_shader_fxo_precise_2758)).xy;
    }
    r1.xyz = asuint((v2.xyzx)).xyz;
    r1.w = asuint(((1.0f).xxxx)).w;
    if (fxo_selection1 == true) {
        precise float4 fxo_shader_fxo_precise_3108 = asfloat(r1.xyzw) * v3.wwww;
        r1.xyzw = asuint((fxo_shader_fxo_precise_3108)).xyzw;
    }
    else {
        precise float4 fxo_shader_fxo_precise_2950 = asfloat(r1.xyzw) * v3.wwww;
        r1.xyzw = asuint((fxo_shader_fxo_precise_2950)).xyzw;
    }
    r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_3280 = mad(asfloat(r1.xyzw), float4(g_effectPower, g_distortionNormalAmount, 0.0f, 0.0f).yyyy, asfloat(r0.xyzw));
            r0.xyzw = asuint((fxo_shader_fxo_precise_3280)).xyzw;
            r1.x = asuint((v2.wwww)).x;
            r1.y = asuint(((0.5f).xxxx)).y;
            r1.xyzw = asuint((tex2D(g_fresnelMapSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_3625 = asfloat(r0.xyzw) * asfloat(r1.wwww);
            r0.xyzw = asuint((fxo_shader_fxo_precise_3625)).xyzw;
            precise float4 fxo_shader_fxo_precise_3749 = asfloat(r0.xyzw) * v4.xxxx;
            r0.xyzw = asuint((fxo_shader_fxo_precise_3749)).xyzw;
            precise float4 fxo_shader_fxo_precise_3864 = asfloat(r0.xyzw) * float4(g_effectPower, g_distortionNormalAmount, 0.0f, 0.0f).xxxx;
            o0.xyzw = (fxo_shader_fxo_precise_3864).xyzw;
        }
        else {
            precise float4 fxo_shader_fxo_precise_3280 = mad(asfloat(r1.xyzw), float4(g_effectPower, g_distortionNormalAmount, 0.0f, 0.0f).yyyy, asfloat(r0.xyzw));
            r0.xyzw = asuint((fxo_shader_fxo_precise_3280)).xyzw;
            precise float4 fxo_shader_fxo_precise_3474 = asfloat(r0.xyzw) * v4.xxxx;
            r0.xyzw = asuint((fxo_shader_fxo_precise_3474)).xyzw;
            precise float4 fxo_shader_fxo_precise_3589 = asfloat(r0.xyzw) * float4(g_effectPower, g_distortionNormalAmount, 0.0f, 0.0f).xxxx;
            o0.xyzw = (fxo_shader_fxo_precise_3589).xyzw;
        }
    }
    else {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_3122 = mad(asfloat(r1.xyzw), float4(g_effectPower, g_distortionNormalAmount, 0.0f, 0.0f).yyyy, asfloat(r0.xyzw));
            r0.xyzw = asuint((fxo_shader_fxo_precise_3122)).xyzw;
            r1.x = asuint((v2.wwww)).x;
            r1.y = asuint(((0.5f).xxxx)).y;
            r1.xyzw = asuint((tex2D(g_fresnelMapSampler, asfloat(r1.xyxx).xy).xyzw)).xyzw;
            precise float4 fxo_shader_fxo_precise_3467 = asfloat(r0.xyzw) * asfloat(r1.wwww);
            r0.xyzw = asuint((fxo_shader_fxo_precise_3467)).xyzw;
            precise float4 fxo_shader_fxo_precise_3591 = asfloat(r0.xyzw) * v4.xxxx;
            r0.xyzw = asuint((fxo_shader_fxo_precise_3591)).xyzw;
            precise float4 fxo_shader_fxo_precise_3706 = asfloat(r0.xyzw) * float4(g_effectPower, g_distortionNormalAmount, 0.0f, 0.0f).xxxx;
            o0.xyzw = (fxo_shader_fxo_precise_3706).xyzw;
        }
        else {
            precise float4 fxo_shader_fxo_precise_3122 = mad(asfloat(r1.xyzw), float4(g_effectPower, g_distortionNormalAmount, 0.0f, 0.0f).yyyy, asfloat(r0.xyzw));
            r0.xyzw = asuint((fxo_shader_fxo_precise_3122)).xyzw;
            precise float4 fxo_shader_fxo_precise_3316 = asfloat(r0.xyzw) * v4.xxxx;
            r0.xyzw = asuint((fxo_shader_fxo_precise_3316)).xyzw;
            precise float4 fxo_shader_fxo_precise_3431 = asfloat(r0.xyzw) * float4(g_effectPower, g_distortionNormalAmount, 0.0f, 0.0f).xxxx;
            o0.xyzw = (fxo_shader_fxo_precise_3431).xyzw;
        }
    }
    output.sv_target0 = o0.xyzw;
    return output;
}

technique ColorShimmer < int renderType = 0; int channelType = 4; int skinned = 0; int instanced = 0; int dualUV = 0; >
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = ((doubleSided) ? NONE : CCW);
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_useTime);
        PixelShader = compile ps_4_0 fxo_entry1(g_alphaFresnelEnable, g_useTime);
    }
}

