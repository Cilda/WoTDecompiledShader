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

ubuffer WindSamplingParams
{
    float4 g_worldCenter;
    float4 g_worldCorner;
    float4 g_worldBounds;
    float4 g_worldBoundsInv;
    uint4 g_windMapDimensions;
    int4 g_cameraShift;
    float g_windDeltaTime;
    float g_windGrassInfluence;
    float g_windPadding2;
    float g_windPadding3;
};

ubuffer WindSimulationParams
{
    float4 g_simulationParams;
    float4 g_windVoxelSize;
    float4 g_windNoiseParams;
    float4 g_windNoiseWorldOffset;
    float4 g_windNoiseScrollSpeed;
    float2 g_windGlobalDirection;
    uint g_windNoiseOctaves;
    uint g_windPadding0;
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
selection int g_advectionChannel = 0 : [0, 1, 2];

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
Texture3D g_windMap;
Texture3D<int4> g_prevDiffusionTarget;
Texture3D<int4> g_windMapX;
Texture3D<int4> g_windMapY;
Texture3D<int4> g_windMapZ;
RWTexture3D g_windInputXRW;
RWTexture3D g_windInputYRW;
RWTexture3D g_windInputZRW;
RWTexture3D g_diffusionTarget;
RWTexture3D<int> g_advectionTarget;
RWTexture3D g_windMapXRW;
RWTexture3D g_windMapYRW;
RWTexture3D g_windMapZRW;
RWTexture3D g_combinedWindRW;

[numthreads(8, 8, 8)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID, uniform int AdvectionChannel)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;

    uint4 fxo_tmp_ssa_s1 = uint4(dispatchThreadID, 0u).xyzx;
    uint4 fxo_tmp_ssa_s2 = asuint(((0.0f).xxxx));
    uint4 fxo_tmp_ssa_s3 = asuint((g_windMapX.Load(asint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s2.w))).xyzw));
    uint4 fxo_tmp_ssa_s4 = asuint((g_windMapY.Load(asint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s2.w))).yxzw));
    uint4 fxo_tmp_ssa_s5 = asuint((g_windMapZ.Load(asint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s2.w))).xyzw));
    uint4 fxo_tmp_ssa_s6 = asuint((float4(asint(uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x)))));
    uint4 fxo_tmp_ssa_s7 = asuint((float4(asint(uint4(fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x)))));
    precise float4 fxo_tmp_precise_s8 = (asfloat(uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.y, fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s6.x)) * float4(0.00024414062f, 0.00024414062f, 0.00024414062f, 0.0f));
    uint4 fxo_tmp_ssa_s9 = asuint((fxo_tmp_precise_s8));
    if (AdvectionChannel == 0) {
        uint fxo_tmp_expr_s10 = asuint(fxo_tmp_ssa_s9).x;
        precise float4 fxo_tmp_precise_s11 = (asfloat(uint4(fxo_tmp_expr_s10, fxo_tmp_expr_s10, fxo_tmp_expr_s10, fxo_tmp_expr_s10)) * float4(g_simulationParams.x, g_simulationParams.y, g_simulationParams.z, g_simulationParams.w).yyyy);
        uint4 fxo_tmp_ssa_s12 = asuint((fxo_tmp_precise_s11));
        uint fxo_tmp_expr_s13 = asuint(fxo_tmp_ssa_s12).w;
        r0.xyz = asuint(fxo_tmp_ssa_s9).xyz;
        r0.w = asuint(fxo_tmp_ssa_s12).w;
        r1.x = asuint(asfloat(((asfloat(uint4(fxo_tmp_expr_s13, fxo_tmp_expr_s13, fxo_tmp_expr_s13, fxo_tmp_expr_s13)) < (0.001f).xxxx)) ? 0xffffffffu : 0u)).x;
    }
    else if (AdvectionChannel == 1) {
        uint fxo_tmp_expr_s87 = asuint(fxo_tmp_ssa_s9).y;
        precise float4 fxo_tmp_precise_s88 = (asfloat(uint4(fxo_tmp_expr_s87, fxo_tmp_expr_s87, fxo_tmp_expr_s87, fxo_tmp_expr_s87)) * float4(g_simulationParams.x, g_simulationParams.y, g_simulationParams.z, g_simulationParams.w).yyyy);
        uint4 fxo_tmp_ssa_s89 = asuint((fxo_tmp_precise_s88));
        uint fxo_tmp_expr_s90 = asuint(fxo_tmp_ssa_s89).w;
        r0.xyz = asuint(fxo_tmp_ssa_s9).xyz;
        r0.w = asuint(fxo_tmp_ssa_s89).w;
        r1.x = asuint(asfloat(((asfloat(uint4(fxo_tmp_expr_s90, fxo_tmp_expr_s90, fxo_tmp_expr_s90, fxo_tmp_expr_s90)) < (0.001f).xxxx)) ? 0xffffffffu : 0u)).x;
    }
    else {
        uint fxo_tmp_expr_s91 = asuint(fxo_tmp_ssa_s9).z;
        precise float4 fxo_tmp_precise_s92 = (asfloat(uint4(fxo_tmp_expr_s91, fxo_tmp_expr_s91, fxo_tmp_expr_s91, fxo_tmp_expr_s91)) * float4(g_simulationParams.x, g_simulationParams.y, g_simulationParams.z, g_simulationParams.w).yyyy);
        uint4 fxo_tmp_ssa_s93 = asuint((fxo_tmp_precise_s92));
        uint fxo_tmp_expr_s94 = asuint(fxo_tmp_ssa_s93).w;
        r0.xyz = asuint(fxo_tmp_ssa_s9).xyz;
        r0.w = asuint(fxo_tmp_ssa_s93).w;
        r1.x = asuint(asfloat(((asfloat(uint4(fxo_tmp_expr_s94, fxo_tmp_expr_s94, fxo_tmp_expr_s94, fxo_tmp_expr_s94)) < (0.001f).xxxx)) ? 0xffffffffu : 0u)).x;
    }
    r1.y = fxo_tmp_ssa_s4.y;
    r2.xy = fxo_tmp_ssa_s6.xy;
    r2.z = fxo_tmp_ssa_s7.z;
    if (asuint((r1.xxxx).x) != 0u) {
        return;
    }
    uint4 fxo_tmp_ssa_s14 = asuint((float4(uint4(dispatchThreadID, 0u).xyzx)));
    precise float4 fxo_tmp_precise_s15 = (asfloat(r0.xyzx) * float4(g_time.x, g_time.y, g_time.z, g_time.w).wwww);
    uint4 fxo_tmp_ssa_s16 = asuint((fxo_tmp_precise_s15));
    precise float4 fxo_tmp_precise_s17 = (asfloat(uint4(asuint(fxo_tmp_ssa_s16).x, asuint(fxo_tmp_ssa_s16).y, asuint(fxo_tmp_ssa_s16).z, asuint(fxo_tmp_ssa_s16).x)) * float4(g_simulationParams.x, g_simulationParams.y, g_simulationParams.z, g_simulationParams.w).zzzz);
    uint4 fxo_tmp_ssa_s18 = asuint((fxo_tmp_precise_s17));
    precise float4 fxo_tmp_precise_s19 = (asfloat(uint4(asuint(fxo_tmp_ssa_s18).x, asuint(fxo_tmp_ssa_s18).y, asuint(fxo_tmp_ssa_s18).z, asuint(fxo_tmp_ssa_s18).x)) / float4(g_windVoxelSize.x, g_windVoxelSize.y, g_windVoxelSize.z, g_windVoxelSize.w).xyzx);
    uint4 fxo_tmp_ssa_s20 = asuint((fxo_tmp_precise_s19));
    precise float4 fxo_tmp_precise_s21 = (asfloat(uint4(asuint(fxo_tmp_ssa_s20).x, asuint(fxo_tmp_ssa_s20).y, asuint(fxo_tmp_ssa_s20).z, asuint(fxo_tmp_ssa_s20).x)) + asfloat(uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.z, fxo_tmp_ssa_s14.x)));
    uint4 fxo_tmp_ssa_s22 = asuint((fxo_tmp_precise_s21));
    uint4 fxo_tmp_ssa_s23 = asuint((floor(asfloat(uint4(asuint(fxo_tmp_ssa_s22).x, asuint(fxo_tmp_ssa_s22).y, asuint(fxo_tmp_ssa_s22).z, asuint(fxo_tmp_ssa_s22).x)))));
    uint4 fxo_tmp_ssa_s24 = asuint((asfloat(uint4(asfloat(uint4(fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.y, fxo_tmp_ssa_s23.z, fxo_tmp_ssa_s23.x))))));
    uint4 fxo_tmp_ssa_s25 = asuint((ceil(asfloat(uint4(asuint(fxo_tmp_ssa_s22).x, asuint(fxo_tmp_ssa_s22).y, asuint(fxo_tmp_ssa_s22).z, asuint(fxo_tmp_ssa_s22).x)))));
    uint4 fxo_tmp_ssa_s26 = asuint((asfloat(uint4(asfloat(uint4(fxo_tmp_ssa_s25.x, fxo_tmp_ssa_s25.y, fxo_tmp_ssa_s25.z, fxo_tmp_ssa_s25.x))))));
    uint4 fxo_tmp_ssa_s27 = asuint((frac(asfloat(uint4(asuint(fxo_tmp_ssa_s20).x, asuint(fxo_tmp_ssa_s20).y, asuint(fxo_tmp_ssa_s20).z, asuint(fxo_tmp_ssa_s20).x)))));
    precise float4 fxo_tmp_precise_s28 = ((-asfloat(uint4(fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.y, fxo_tmp_ssa_s27.z, fxo_tmp_ssa_s27.x))) + float4(1.0f, 1.0f, 1.0f, 0.0f));
    uint4 fxo_tmp_ssa_s29 = asuint((fxo_tmp_precise_s28));
    uint4 fxo_tmp_ssa_s30 = (asint((asuint(float4(asfloat(g_windMapDimensions.x), asfloat(g_windMapDimensions.y), asfloat(g_windMapDimensions.z), asfloat(g_windMapDimensions.w)).xyzx) + uint4(4294967295u, 4294967295u, 4294967295u, 0u))));
    uint4 fxo_tmp_expr_s31 = asuint(fxo_tmp_ssa_s29);
    precise float4 fxo_tmp_precise_s32 = (asfloat(uint4(fxo_tmp_expr_s31.y, fxo_tmp_expr_s31.y, fxo_tmp_expr_s31.y, fxo_tmp_expr_s31.y)) * asfloat(uint4(fxo_tmp_expr_s31.x, fxo_tmp_expr_s31.x, fxo_tmp_expr_s31.x, fxo_tmp_expr_s31.x)));
    uint4 fxo_tmp_ssa_s33 = asuint((fxo_tmp_precise_s32));
    uint4 fxo_tmp_ssa_s34 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s24.x, fxo_tmp_ssa_s24.y, fxo_tmp_ssa_s24.z, fxo_tmp_ssa_s24.x)) < asuint(uint4(fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.y, fxo_tmp_ssa_s30.z, fxo_tmp_ssa_s30.x)))) ? 0xffffffffu : 0u)));
    r0.xyz = fxo_tmp_ssa_s27.xyz;
    r1.xyz = fxo_tmp_ssa_s26.xyz;
    r1.w = asuint(fxo_tmp_ssa_s33).w;
    r2.xyz = fxo_tmp_ssa_s24.xyz;
    r3.xyz = asuint(fxo_tmp_ssa_s29).xyz;
    r4.xyz = fxo_tmp_ssa_s30.xyz;
    r5.xyz = asuint(asfloat(((asuint(uint4(0u, 0u, 0u, 0u)) < asuint(uint4(fxo_tmp_ssa_s24.x, fxo_tmp_ssa_s24.y, fxo_tmp_ssa_s24.z, fxo_tmp_ssa_s24.x)))) ? 0xffffffffu : 0u)).xyz;
    r6.xyz = fxo_tmp_ssa_s34.xyz;
    r5.xyz = ((r5.xyzx & r6.xyzx)).xyz;
    r3.w = ((r5.yyyy & r5.xxxx)).w;
    r3.w = ((r5.zzzz & r3.wwww)).w;
    if (asuint((r3.wwww).x) != 0u) {
        precise float4 fxo_tmp_precise_s39 = (asfloat(r3.zzzz) * asfloat(r1.wwww));
        uint4 fxo_tmp_ssa_s40 = asuint((fxo_tmp_precise_s39));
        r3.w = fxo_tmp_ssa_s40.w;
        precise float4 fxo_tmp_precise_s41 = (asfloat(r0.wwww) * asfloat(r3.wwww));
        uint4 fxo_tmp_ssa_s42 = asuint((fxo_tmp_precise_s41));
        r3.w = fxo_tmp_ssa_s42.w;
        precise float4 fxo_tmp_precise_s43 = (asfloat(r3.wwww) * (4096.0f).xxxx);
        uint4 fxo_tmp_ssa_s44 = asuint((fxo_tmp_precise_s43));
        r3.w = fxo_tmp_ssa_s44.w;
        r3.w = asuint((asfloat(int4(asfloat(r3.wwww))))).w;
        InterlockedAdd(g_advectionTarget[asuint(r2.xyzx).xyz], asint(asuint(r3.wwww)).x);
    }
    r2.w = r1.zzzz.w;
    r5.xyz = asuint(asfloat(((asuint(uint4(0u, 0u, 0u, 0u)) < asuint(r2.xywx))) ? 0xffffffffu : 0u)).xyz;
    r6.xyz = asuint(asfloat(((asuint(r2.xywx) < asuint(r4.xyzx))) ? 0xffffffffu : 0u)).xyz;
    r5.xyz = ((r5.xyzx & r6.xyzx)).xyz;
    r3.w = ((r5.yyyy & r5.xxxx)).w;
    r3.w = ((r5.zzzz & r3.wwww)).w;
    if (asuint((r3.wwww).x) != 0u) {
        precise float4 fxo_tmp_precise_s45 = (asfloat(r0.zzzz) * asfloat(r1.wwww));
        uint4 fxo_tmp_ssa_s46 = asuint((fxo_tmp_precise_s45));
        r1.w = fxo_tmp_ssa_s46.w;
        precise float4 fxo_tmp_precise_s47 = (asfloat(r0.wwww) * asfloat(r1.wwww));
        uint4 fxo_tmp_ssa_s48 = asuint((fxo_tmp_precise_s47));
        r1.w = fxo_tmp_ssa_s48.w;
        precise float4 fxo_tmp_precise_s49 = (asfloat(r1.wwww) * (4096.0f).xxxx);
        uint4 fxo_tmp_ssa_s50 = asuint((fxo_tmp_precise_s49));
        r1.w = fxo_tmp_ssa_s50.w;
        r1.w = asuint((asfloat(int4(asfloat(r1.wwww))))).w;
        InterlockedAdd(g_advectionTarget[asuint(r2.xywx).xyz], asint(asuint(r1.wwww)).x);
    }
    precise float4 fxo_tmp_precise_s35 = (asfloat(r0.yxyy) * asfloat(r3.xyxx));
    uint4 fxo_tmp_ssa_s36 = asuint((fxo_tmp_precise_s35));
    r3.xy = asuint(fxo_tmp_ssa_s36).xy;
    r5.xzw = r2.xxzw.xzw;
    r5.y = r1.yyyy.y;
    r6.xyz = asuint(asfloat(((asuint(uint4(0u, 0u, 0u, 0u)) < asuint(r5.xyzx))) ? 0xffffffffu : 0u)).xyz;
    r7.xyz = asuint(asfloat(((asuint(r5.xyzx) < asuint(r4.xyzx))) ? 0xffffffffu : 0u)).xyz;
    r6.xyz = ((r6.xyzx & r7.xyzx)).xyz;
    r1.w = ((r6.yyyy & r6.xxxx)).w;
    r1.w = ((r6.zzzz & r1.wwww)).w;
    if (asuint((r1.wwww).x) != 0u) {
        precise float4 fxo_tmp_precise_s51 = (asfloat(r3.zzzz) * asfloat(r3.xxxx));
        uint4 fxo_tmp_ssa_s52 = asuint((fxo_tmp_precise_s51));
        r1.w = fxo_tmp_ssa_s52.w;
        precise float4 fxo_tmp_precise_s53 = (asfloat(r0.wwww) * asfloat(r1.wwww));
        uint4 fxo_tmp_ssa_s54 = asuint((fxo_tmp_precise_s53));
        r1.w = fxo_tmp_ssa_s54.w;
        precise float4 fxo_tmp_precise_s55 = (asfloat(r1.wwww) * (4096.0f).xxxx);
        uint4 fxo_tmp_ssa_s56 = asuint((fxo_tmp_precise_s55));
        r1.w = fxo_tmp_ssa_s56.w;
        r1.w = asuint((asfloat(int4(asfloat(r1.wwww))))).w;
        InterlockedAdd(g_advectionTarget[asuint(r5.xyzx).xyz], asint(asuint(r1.wwww)).x);
    }
    r6.xyz = asuint(asfloat(((asuint(uint4(0u, 0u, 0u, 0u)) < asuint(r5.xywx))) ? 0xffffffffu : 0u)).xyz;
    r7.xyz = asuint(asfloat(((asuint(r5.xywx) < asuint(r4.xyzx))) ? 0xffffffffu : 0u)).xyz;
    r6.xyz = ((r6.xyzx & r7.xyzx)).xyz;
    r1.w = ((r6.yyyy & r6.xxxx)).w;
    r1.w = ((r6.zzzz & r1.wwww)).w;
    if (asuint((r1.wwww).x) != 0u) {
        precise float4 fxo_tmp_precise_s57 = (asfloat(r0.zzzz) * asfloat(r3.xxxx));
        uint4 fxo_tmp_ssa_s58 = asuint((fxo_tmp_precise_s57));
        r1.w = fxo_tmp_ssa_s58.w;
        precise float4 fxo_tmp_precise_s59 = (asfloat(r0.wwww) * asfloat(r1.wwww));
        uint4 fxo_tmp_ssa_s60 = asuint((fxo_tmp_precise_s59));
        r1.w = fxo_tmp_ssa_s60.w;
        precise float4 fxo_tmp_precise_s61 = (asfloat(r1.wwww) * (4096.0f).xxxx);
        uint4 fxo_tmp_ssa_s62 = asuint((fxo_tmp_precise_s61));
        r1.w = fxo_tmp_ssa_s62.w;
        r1.w = asuint((asfloat(int4(asfloat(r1.wwww))))).w;
        InterlockedAdd(g_advectionTarget[asuint(r5.xywx).xyz], asint(asuint(r1.wwww)).x);
    }
    r2.x = r1.xxxx.x;
    r6.xyz = asuint(asfloat(((asuint(uint4(0u, 0u, 0u, 0u)) < asuint(r2.xyzx))) ? 0xffffffffu : 0u)).xyz;
    r7.xyz = asuint(asfloat(((asuint(r2.xyzx) < asuint(r4.xyzx))) ? 0xffffffffu : 0u)).xyz;
    r6.xyz = ((r6.xyzx & r7.xyzx)).xyz;
    r1.w = ((r6.yyyy & r6.xxxx)).w;
    r1.w = ((r6.zzzz & r1.wwww)).w;
    if (asuint((r1.wwww).x) != 0u) {
        precise float4 fxo_tmp_precise_s63 = (asfloat(r3.zzzz) * asfloat(r3.yyyy));
        uint4 fxo_tmp_ssa_s64 = asuint((fxo_tmp_precise_s63));
        r1.w = fxo_tmp_ssa_s64.w;
        precise float4 fxo_tmp_precise_s65 = (asfloat(r0.wwww) * asfloat(r1.wwww));
        uint4 fxo_tmp_ssa_s66 = asuint((fxo_tmp_precise_s65));
        r1.w = fxo_tmp_ssa_s66.w;
        precise float4 fxo_tmp_precise_s67 = (asfloat(r1.wwww) * (4096.0f).xxxx);
        uint4 fxo_tmp_ssa_s68 = asuint((fxo_tmp_precise_s67));
        r1.w = fxo_tmp_ssa_s68.w;
        r1.w = asuint((asfloat(int4(asfloat(r1.wwww))))).w;
        InterlockedAdd(g_advectionTarget[asuint(r2.xyzx).xyz], asint(asuint(r1.wwww)).x);
    }
    r2.w = r5.wwww.w;
    r6.xyz = asuint(asfloat(((asuint(uint4(0u, 0u, 0u, 0u)) < asuint(r2.xywx))) ? 0xffffffffu : 0u)).xyz;
    r7.xyz = asuint(asfloat(((asuint(r2.xywx) < asuint(r4.xyzx))) ? 0xffffffffu : 0u)).xyz;
    r6.xyz = ((r6.xyzx & r7.xyzx)).xyz;
    r1.w = ((r6.yyyy & r6.xxxx)).w;
    r1.w = ((r6.zzzz & r1.wwww)).w;
    if (asuint((r1.wwww).x) != 0u) {
        precise float4 fxo_tmp_precise_s69 = (asfloat(r0.zzzz) * asfloat(r3.yyyy));
        uint4 fxo_tmp_ssa_s70 = asuint((fxo_tmp_precise_s69));
        r1.w = fxo_tmp_ssa_s70.w;
        precise float4 fxo_tmp_precise_s71 = (asfloat(r0.wwww) * asfloat(r1.wwww));
        uint4 fxo_tmp_ssa_s72 = asuint((fxo_tmp_precise_s71));
        r1.w = fxo_tmp_ssa_s72.w;
        precise float4 fxo_tmp_precise_s73 = (asfloat(r1.wwww) * (4096.0f).xxxx);
        uint4 fxo_tmp_ssa_s74 = asuint((fxo_tmp_precise_s73));
        r1.w = fxo_tmp_ssa_s74.w;
        r1.w = asuint((asfloat(int4(asfloat(r1.wwww))))).w;
        InterlockedAdd(g_advectionTarget[asuint(r2.xywx).xyz], asint(asuint(r1.wwww)).x);
    }
    precise float4 fxo_tmp_precise_s37 = (asfloat(r0.yyyy) * asfloat(r0.xxxx));
    uint4 fxo_tmp_ssa_s38 = asuint((fxo_tmp_precise_s37));
    r0.x = asuint(fxo_tmp_ssa_s38).x;
    r5.xz = r2.xxzx.xz;
    r2.xyz = asuint(asfloat(((asuint(uint4(0u, 0u, 0u, 0u)) < asuint(r5.xyzx))) ? 0xffffffffu : 0u)).xyz;
    r3.xy = asuint(asfloat(((asuint(r5.xyxz) < asuint(r4.xyxz))) ? 0xffffffffu : 0u)).xy;
    r3.w = asuint(asfloat(((asuint(r5.xyxz) < asuint(r4.xyxz))) ? 0xffffffffu : 0u)).w;
    r2.xyz = ((r2.xyzx & r3.xywx)).xyz;
    r0.y = ((r2.yyyy & r2.xxxx)).y;
    r0.y = ((r2.zzzz & r0.yyyy)).y;
    if (asuint((r0.yyyy).x) != 0u) {
        precise float4 fxo_tmp_precise_s75 = (asfloat(r3.zzzz) * asfloat(r0.xxxx));
        uint4 fxo_tmp_ssa_s76 = asuint((fxo_tmp_precise_s75));
        r0.y = fxo_tmp_ssa_s76.y;
        precise float4 fxo_tmp_precise_s77 = (asfloat(r0.wwww) * asfloat(r0.yyyy));
        uint4 fxo_tmp_ssa_s78 = asuint((fxo_tmp_precise_s77));
        r0.y = fxo_tmp_ssa_s78.y;
        precise float4 fxo_tmp_precise_s79 = (asfloat(r0.yyyy) * (4096.0f).xxxx);
        uint4 fxo_tmp_ssa_s80 = asuint((fxo_tmp_precise_s79));
        r0.y = fxo_tmp_ssa_s80.y;
        r0.y = asuint((asfloat(int4(asfloat(r0.yyyy))))).y;
        InterlockedAdd(g_advectionTarget[asuint(r5.xyzx).xyz], asint(asuint(r0.yyyy)).x);
    }
    r2.xyz = asuint(asfloat(((asuint(uint4(0u, 0u, 0u, 0u)) < asuint(r1.xyzx))) ? 0xffffffffu : 0u)).xyz;
    r3.xyz = asuint(asfloat(((asuint(r1.xyzx) < asuint(r4.xyzx))) ? 0xffffffffu : 0u)).xyz;
    r2.xyz = ((r2.xyzx & r3.xyzx)).xyz;
    r0.y = ((r2.yyyy & r2.xxxx)).y;
    r0.y = ((r2.zzzz & r0.yyyy)).y;
    if (asuint((r0.yyyy).x) != 0u) {
        precise float4 fxo_tmp_precise_s81 = (asfloat(r0.zzzz) * asfloat(r0.xxxx));
        uint4 fxo_tmp_ssa_s82 = asuint((fxo_tmp_precise_s81));
        r0.x = fxo_tmp_ssa_s82.x;
        precise float4 fxo_tmp_precise_s83 = (asfloat(r0.wwww) * asfloat(r0.xxxx));
        uint4 fxo_tmp_ssa_s84 = asuint((fxo_tmp_precise_s83));
        r0.x = fxo_tmp_ssa_s84.x;
        precise float4 fxo_tmp_precise_s85 = (asfloat(r0.xxxx) * (4096.0f).xxxx);
        uint4 fxo_tmp_ssa_s86 = asuint((fxo_tmp_precise_s85));
        r0.x = fxo_tmp_ssa_s86.x;
        r0.x = asuint((asfloat(int4(asfloat(r0.xxxx))))).x;
        InterlockedAdd(g_advectionTarget[asuint(r1.xyzx).xyz], asint(asuint(r0.xxxx)).x);
    }
    return;
}

[numthreads(8, 8, 8)]
void fxo_entry1(uint3 dispatchThreadID : SV_DispatchThreadID, uniform int AdvectionChannel)
{
    uint4 r0 = 0u;

    uint4 fxo_tmp_ssa_s1 = uint4(dispatchThreadID, 0u).xyzx;
    uint4 fxo_tmp_ssa_s2 = asuint(((0.0f).xxxx));
    if (AdvectionChannel == 0) {
        uint4 fxo_tmp_ssa_s3 = asuint((g_windMapX.Load(asint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s2.w))).xyzw));
        uint4 fxo_tmp_ssa_s4 = asuint((float4(asint(uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x)))));
        precise float4 fxo_tmp_precise_s5 = (asfloat(uint4(fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x)) * (0.00024414062f).xxxx);
        uint4 fxo_tmp_ssa_s6 = asuint((fxo_tmp_precise_s5));
        uint fxo_tmp_expr_s7 = asuint(fxo_tmp_ssa_s6).x;
        precise float4 fxo_tmp_precise_s8 = (asfloat(uint4(fxo_tmp_expr_s7, fxo_tmp_expr_s7, fxo_tmp_expr_s7, fxo_tmp_expr_s7)) * (4096.0f).xxxx);
        uint4 fxo_tmp_ssa_s9 = asuint((fxo_tmp_precise_s8));
        uint fxo_tmp_expr_s10 = asuint(fxo_tmp_ssa_s9).x;
        uint4 fxo_tmp_ssa_s11 = asuint((asfloat(int4(asfloat(uint4(fxo_tmp_expr_s10, fxo_tmp_expr_s10, fxo_tmp_expr_s10, fxo_tmp_expr_s10))))));
        g_advectionTarget[uint3(dispatchThreadID.x, dispatchThreadID.y, dispatchThreadID.z)] = (asint(uint4(fxo_tmp_ssa_s11.x, fxo_tmp_ssa_s11.x, fxo_tmp_ssa_s11.x, fxo_tmp_ssa_s11.x))).x;
        r0.x = fxo_tmp_ssa_s11.x;
    }
    else if (AdvectionChannel == 1) {
        uint4 fxo_tmp_ssa_s12 = asuint((g_windMapY.Load(asint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s2.w))).xyzw));
        uint4 fxo_tmp_ssa_s13 = asuint((float4(asint(uint4(fxo_tmp_ssa_s12.x, fxo_tmp_ssa_s12.x, fxo_tmp_ssa_s12.x, fxo_tmp_ssa_s12.x)))));
        precise float4 fxo_tmp_precise_s14 = (asfloat(uint4(fxo_tmp_ssa_s13.x, fxo_tmp_ssa_s13.x, fxo_tmp_ssa_s13.x, fxo_tmp_ssa_s13.x)) * (0.00024414062f).xxxx);
        uint4 fxo_tmp_ssa_s15 = asuint((fxo_tmp_precise_s14));
        uint fxo_tmp_expr_s16 = asuint(fxo_tmp_ssa_s15).x;
        precise float4 fxo_tmp_precise_s17 = (asfloat(uint4(fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16)) * (4096.0f).xxxx);
        uint4 fxo_tmp_ssa_s18 = asuint((fxo_tmp_precise_s17));
        uint fxo_tmp_expr_s19 = asuint(fxo_tmp_ssa_s18).x;
        uint4 fxo_tmp_ssa_s20 = asuint((asfloat(int4(asfloat(uint4(fxo_tmp_expr_s19, fxo_tmp_expr_s19, fxo_tmp_expr_s19, fxo_tmp_expr_s19))))));
        g_advectionTarget[uint3(dispatchThreadID.x, dispatchThreadID.y, dispatchThreadID.z)] = (asint(uint4(fxo_tmp_ssa_s20.x, fxo_tmp_ssa_s20.x, fxo_tmp_ssa_s20.x, fxo_tmp_ssa_s20.x))).x;
        r0.x = fxo_tmp_ssa_s20.x;
    }
    else {
        uint4 fxo_tmp_ssa_s21 = asuint((g_windMapZ.Load(asint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s2.w))).xyzw));
        uint4 fxo_tmp_ssa_s22 = asuint((float4(asint(uint4(fxo_tmp_ssa_s21.x, fxo_tmp_ssa_s21.x, fxo_tmp_ssa_s21.x, fxo_tmp_ssa_s21.x)))));
        precise float4 fxo_tmp_precise_s23 = (asfloat(uint4(fxo_tmp_ssa_s22.x, fxo_tmp_ssa_s22.x, fxo_tmp_ssa_s22.x, fxo_tmp_ssa_s22.x)) * (0.00024414062f).xxxx);
        uint4 fxo_tmp_ssa_s24 = asuint((fxo_tmp_precise_s23));
        uint fxo_tmp_expr_s25 = asuint(fxo_tmp_ssa_s24).x;
        precise float4 fxo_tmp_precise_s26 = (asfloat(uint4(fxo_tmp_expr_s25, fxo_tmp_expr_s25, fxo_tmp_expr_s25, fxo_tmp_expr_s25)) * (4096.0f).xxxx);
        uint4 fxo_tmp_ssa_s27 = asuint((fxo_tmp_precise_s26));
        uint fxo_tmp_expr_s28 = asuint(fxo_tmp_ssa_s27).x;
        uint4 fxo_tmp_ssa_s29 = asuint((asfloat(int4(asfloat(uint4(fxo_tmp_expr_s28, fxo_tmp_expr_s28, fxo_tmp_expr_s28, fxo_tmp_expr_s28))))));
        g_advectionTarget[uint3(dispatchThreadID.x, dispatchThreadID.y, dispatchThreadID.z)] = (asint(uint4(fxo_tmp_ssa_s29.x, fxo_tmp_ssa_s29.x, fxo_tmp_ssa_s29.x, fxo_tmp_ssa_s29.x))).x;
        r0.x = fxo_tmp_ssa_s29.x;
    }
    r0.yz = fxo_tmp_ssa_s1.yz;
    r0.w = fxo_tmp_ssa_s2.w;
    return;
}

[numthreads(8, 8, 8)]
void fxo_entry2(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    uint4 fxo_tmp_ssa_s1 = uint4(dispatchThreadID, 0u).xyzx;
    uint4 fxo_tmp_ssa_s2 = asuint(((0.0f).xxxx));
    uint4 fxo_tmp_ssa_s3 = asuint((g_windMapX.Load(asint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s2.w))).xyzw));
    g_windMapXRW[uint3(dispatchThreadID.x, dispatchThreadID.y, dispatchThreadID.z)] = (asint(uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x))).x;
    uint4 fxo_tmp_ssa_s4 = asuint((g_windMapY.Load(asint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s2.w))).xyzw));
    uint4 fxo_tmp_ssa_s5 = asuint((g_windMapZ.Load(asint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s2.w))).xyzw));
    g_windMapZRW[uint3(dispatchThreadID.x, dispatchThreadID.y, dispatchThreadID.z)] = (asint(uint4(fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x))).x;
    g_windMapYRW[uint3(dispatchThreadID.x, dispatchThreadID.y, dispatchThreadID.z)] = (asint(uint4(fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x))).x;
    r0.x = fxo_tmp_ssa_s5.x;
    r0.yz = fxo_tmp_ssa_s1.yz;
    r0.w = fxo_tmp_ssa_s2.w;
    r1.x = fxo_tmp_ssa_s4.x;
    return;
}

[numthreads(8, 8, 8)]
void fxo_entry3(uint3 dispatchThreadID : SV_DispatchThreadID)
{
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
    uint4 r10 = 0u;
    uint4 r11 = 0u;
    uint4 r12 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((float4(uint4(dispatchThreadID, 0u).xzyx)));
    uint4 fxo_tmp_ssa_s2 = asuint((float4(asuint(float4(asfloat(g_windMapDimensions.x), asfloat(g_windMapDimensions.y), asfloat(g_windMapDimensions.z), asfloat(g_windMapDimensions.w)).xzyx))));
    precise float4 fxo_tmp_precise_s3 = (asfloat(fxo_tmp_ssa_s1) / asfloat(fxo_tmp_ssa_s2));
    precise float4 fxo_tmp_precise_s4 = (float4(g_worldCenter.x, g_worldCenter.y, g_worldCenter.z, g_worldCenter.w).xzyx + float4(g_worldCorner.x, g_worldCorner.y, g_worldCorner.z, g_worldCorner.w).xzyx);
    precise float4 fxo_tmp_precise_s5 = mad(fxo_tmp_precise_s3, float4(g_worldBounds.x, g_worldBounds.y, g_worldBounds.z, g_worldBounds.w).xzyx, fxo_tmp_precise_s4);
    precise float4 fxo_tmp_precise_s6 = mad(float4(g_windNoiseScrollSpeed.x, g_windNoiseScrollSpeed.y, g_windNoiseScrollSpeed.z, g_windNoiseScrollSpeed.w).xzyx, float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, fxo_tmp_precise_s5);
    precise float4 fxo_tmp_precise_s7 = (fxo_tmp_precise_s6 + float4(g_windNoiseWorldOffset.x, g_windNoiseWorldOffset.y, g_windNoiseWorldOffset.z, g_windNoiseWorldOffset.w).xzyx);
    precise float4 fxo_tmp_precise_s8 = (fxo_tmp_precise_s7 + float4(123.4f, 123.4f, -123.4f, -123.4f));
    uint4 fxo_ssa_104_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_112_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_tmp_ssa_s10 = asuint((float4(1.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_tmp_ssa_s11 = asuint((float4(g_windNoiseParams.x, g_windNoiseParams.y, g_windNoiseParams.z, g_windNoiseParams.w).xxxx));
    uint4 fxo_ssa_134_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    r0.x = fxo_tmp_ssa_s10.x;
    r0.yz = asuint(fxo_tmp_precise_s7).yz;
    r0.w = fxo_tmp_ssa_s10.w;
    r1.xyzw = asuint(fxo_tmp_precise_s8).xyzw;
    r2.xy = fxo_ssa_134_0.xy;
    r2.z = fxo_tmp_ssa_s11.z;
    r2.w = fxo_ssa_134_0.w;
    r3.xy = fxo_ssa_104_0.xy;
    r4.xy = fxo_ssa_112_0.xy;
    while (true) {
        r3.z = asuint((asfloat(((asint(r2.wwww) >= asint(asuint(float4(g_windGlobalDirection.x, g_windGlobalDirection.y, asfloat(g_windNoiseOctaves), asfloat(g_windPadding0)).zzzz)))) ? 0xffffffffu : 0u))).z;
        if (asuint((r3.zzzz).x) != 0u) {
            break;
        }
        precise float4 fxo_tmp_precise_s28 = (asfloat(r0.yyyz) * asfloat(r2.zzzz));
        uint4 fxo_tmp_ssa_s29 = asuint((fxo_tmp_precise_s28));
        r3.zw = fxo_tmp_ssa_s29.zw;
        r5.xy = asuint((floor(asfloat(r3.zwzz)))).xy;
        precise float4 fxo_tmp_precise_s30 = (asfloat(r5.xxxy) + float4(0.0f, 0.0f, 1.0f, 1.0f));
        uint4 fxo_tmp_ssa_s31 = asuint((fxo_tmp_precise_s30));
        r5.zw = fxo_tmp_ssa_s31.zw;
        precise float4 fxo_tmp_precise_s32 = mad(asfloat(r0.yzyz), asfloat(r2.zzzz), (-asfloat(r5)));
        r6.xyzw = asuint((fxo_tmp_precise_s32)).xyzw;
        precise float4 fxo_precise_186 = (asfloat(r5) * float4(0.014084507f, 0.014084507f, 0.014084507f, 0.014084507f));
        r7.xyzw = asuint((fxo_precise_186)).xyzw;
        r7.xyzw = asuint((floor(asfloat(r7)))).xyzw;
        precise float4 fxo_precise_201 = mad((-asfloat(r7)), float4(71.0f, 71.0f, 71.0f, 71.0f), asfloat(r5));
        r5.xyzw = asuint((fxo_precise_201)).xyzw;
        precise float4 fxo_precise_214 = (asfloat(r5) + float4(26.0f, 161.0f, 26.0f, 161.0f));
        r5.xyzw = asuint((fxo_precise_214)).xyzw;
        precise float4 fxo_precise_224 = (asfloat(r5) * asfloat(r5));
        r5.xyzw = asuint((fxo_precise_224)).xyzw;
        precise float4 fxo_precise_231 = (asfloat(r5.yyww) * asfloat(r5.xzxz));
        r5.xyzw = asuint((fxo_precise_231)).xyzw;
        precise float4 fxo_precise_238 = (asfloat(r5) * float4(0.0010513747f, 0.0010513747f, 0.0010513747f, 0.0010513747f));
        r7.xyzw = asuint((fxo_precise_238)).xyzw;
        r7.xyzw = asuint((frac(asfloat(r7)))).xyzw;
        precise float4 fxo_precise_253 = (asfloat(r5) * float4(0.0015553312f, 0.0015553312f, 0.0015553312f, 0.0015553312f));
        r5.xyzw = asuint((fxo_precise_253)).xyzw;
        r5.xyzw = asuint((frac(asfloat(r5)))).xyzw;
        precise float4 fxo_precise_268 = (asfloat(r7) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
        r7.xyzw = asuint((fxo_precise_268)).xyzw;
        precise float4 fxo_precise_278 = (asfloat(r5) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
        r5.xyzw = asuint((fxo_precise_278)).xyzw;
        precise float4 fxo_precise_288 = (asfloat(r5) * asfloat(r5));
        r8.xyzw = asuint((fxo_precise_288)).xyzw;
        precise float4 fxo_precise_295 = mad(asfloat(r7), asfloat(r7), asfloat(r8));
        r8.xyzw = asuint((fxo_precise_295)).xyzw;
        r8.xyzw = asuint((rsqrt(asfloat(r8)))).xyzw;
        precise float4 fxo_precise_309 = (asfloat(r7) * asfloat(r8));
        r7.xyzw = asuint((fxo_precise_309)).xyzw;
        precise float4 fxo_precise_316 = (asfloat(r5.xwyz) * asfloat(r8.xwyz));
        r5.xyzw = asuint((fxo_precise_316)).xyzw;
        precise float4 fxo_precise_323 = (asfloat(r6.yyww) * asfloat(r5.xzwy));
        r8.xyzw = asuint((fxo_precise_323)).xyzw;
        precise float4 fxo_precise_330 = mad(asfloat(r7), asfloat(r6.xzxz), asfloat(r8));
        r8.xyzw = asuint((fxo_precise_330)).xyzw;
        r9.x = r8.xxxx.x;
        r9.y = r7.xxxx.y;
        r9.z = r5.xxxx.z;
        r10.x = r8.yyyy.x;
        r10.y = r7.yyyy.y;
        r10.z = r5.zzzz.z;
        precise float4 fxo_precise_369 = ((-asfloat(r9.xyzx)) + asfloat(r10.xyzx));
        uint4 fxo_ssa_369_0 = asuint((fxo_precise_369));
        r10.xyz = fxo_ssa_369_0.xyz;
        r11.zw = r8.zzzz.zw;
        r11.x = r7.zzzz.x;
        r11.y = r5.wwww.y;
        precise float4 fxo_precise_392 = ((-asfloat(r9.xyzx)) + asfloat(r11.wxyw));
        uint4 fxo_ssa_392_0 = asuint((fxo_precise_392));
        r7.xyz = fxo_ssa_392_0.xyz;
        r5.zw = r8.wwww.zw;
        r5.x = r7.wwww.x;
        precise float4 fxo_precise_410 = ((-asfloat(r11)) + asfloat(r5));
        r5.xyzw = asuint((fxo_precise_410)).xyzw;
        precise float4 fxo_precise_418 = ((-asfloat(r10.yzxx)) + asfloat(r5));
        r5.xyzw = asuint((fxo_precise_418)).xyzw;
        precise float4 fxo_precise_426 = (asfloat(r6.xyxy) * asfloat(r6.xyxy));
        r8.xyzw = asuint((fxo_precise_426)).xyzw;
        precise float4 fxo_precise_433 = mad(asfloat(r6.xyxy), float4(6.0f, 6.0f, 0.0f, 0.0f), float4(-15.0f, -15.0f, 30.0f, 30.0f));
        r11.xyzw = asuint((fxo_precise_433)).xyzw;
        precise float4 fxo_precise_448 = mad(asfloat(r6.xyxy), asfloat(r11), float4(10.0f, 10.0f, -60.0f, -60.0f));
        r11.xyzw = asuint((fxo_precise_448)).xyzw;
        precise float4 fxo_precise_460 = mad(asfloat(r6.xyxy), asfloat(r11), float4(0.0f, 0.0f, 30.0f, 30.0f));
        r6.xyzw = asuint((fxo_precise_460)).xyzw;
        precise float4 fxo_precise_472 = (asfloat(r6) * asfloat(r8));
        r6.xyzw = asuint((fxo_precise_472)).xyzw;
        precise float4 fxo_precise_479 = mad(asfloat(r6.xxxx), asfloat(r10.yyyz), asfloat(r9.yyyz));
        uint4 fxo_ssa_479_0 = asuint((fxo_precise_479));
        r3.zw = fxo_ssa_479_0.zw;
        precise float4 fxo_precise_488 = mad(asfloat(r6.xxxx), asfloat(r5.xxxy), asfloat(r7.yyyz));
        uint4 fxo_ssa_488_0 = asuint((fxo_precise_488));
        r4.zw = fxo_ssa_488_0.zw;
        precise float4 fxo_precise_497 = mad(asfloat(r6.yyyy), asfloat(r4.zzzw), asfloat(r3.zzzw));
        uint4 fxo_ssa_497_0 = asuint((fxo_precise_497));
        r3.zw = fxo_ssa_497_0.zw;
        r10.w = r7.xxxx.w;
        precise float4 fxo_precise_511 = mad(asfloat(r6.yyyx), asfloat(r5.zzzw), asfloat(r10.xxxw));
        uint4 fxo_ssa_511_0 = asuint((fxo_precise_511));
        r4.zw = fxo_ssa_511_0.zw;
        precise float4 fxo_precise_520 = mad(asfloat(r6.zzzw), asfloat(r4.zzzw), asfloat(r3.zzzw));
        uint4 fxo_ssa_520_0 = asuint((fxo_precise_520));
        r3.zw = fxo_ssa_520_0.zw;
        precise float4 fxo_precise_529 = (asfloat(r0.xxxx) * asfloat(r3.zzzw));
        uint4 fxo_ssa_529_0 = asuint((fxo_precise_529));
        r3.zw = fxo_ssa_529_0.zw;
        precise float4 fxo_tmp_precise_s70 = mad(asfloat(r3.zwzz), float4(1.4142135f, 1.4142135f, 0.0f, 0.0f), asfloat(r2.xyxx));
        uint4 fxo_tmp_ssa_s71 = asuint((fxo_tmp_precise_s70));
        r2.xy = fxo_tmp_ssa_s71.xy;
        precise float4 fxo_tmp_precise_s72 = (asfloat(r1) * asfloat(r2.zzzz));
        r5.xyzw = asuint((fxo_tmp_precise_s72)).xyzw;
        r5.xyzw = asuint((floor(asfloat(r5)))).xyzw;
        precise float4 fxo_tmp_precise_s73 = (asfloat(r5.xyxy) + float4(0.0f, 0.0f, 1.0f, 1.0f));
        r6.xyzw = asuint((fxo_tmp_precise_s73)).xyzw;
        precise float4 fxo_tmp_precise_s74 = mad(asfloat(r1.xyxy), asfloat(r2.zzzz), (-asfloat(r6)));
        r7.xyzw = asuint((fxo_tmp_precise_s74)).xyzw;
        precise float4 fxo_tmp_precise_s75 = (asfloat(r6) * float4(0.014084507f, 0.014084507f, 0.014084507f, 0.014084507f));
        r8.xyzw = asuint((fxo_tmp_precise_s75)).xyzw;
        r8.xyzw = asuint((floor(asfloat(r8)))).xyzw;
        precise float4 fxo_tmp_precise_s76 = mad((-asfloat(r8)), float4(71.0f, 71.0f, 71.0f, 71.0f), asfloat(r6));
        r6.xyzw = asuint((fxo_tmp_precise_s76)).xyzw;
        precise float4 fxo_tmp_precise_s77 = (asfloat(r6) + float4(26.0f, 161.0f, 26.0f, 161.0f));
        r6.xyzw = asuint((fxo_tmp_precise_s77)).xyzw;
        precise float4 fxo_precise_618 = (asfloat(r6) * asfloat(r6));
        r6.xyzw = asuint((fxo_precise_618)).xyzw;
        precise float4 fxo_tmp_precise_s79 = (asfloat(r6.yyww) * asfloat(r6.xzxz));
        r6.xyzw = asuint((fxo_tmp_precise_s79)).xyzw;
        precise float4 fxo_tmp_precise_s80 = (asfloat(r6) * float4(0.0010513747f, 0.0010513747f, 0.0010513747f, 0.0010513747f));
        r8.xyzw = asuint((fxo_tmp_precise_s80)).xyzw;
        r8.xyzw = asuint((frac(asfloat(r8)))).xyzw;
        precise float4 fxo_tmp_precise_s81 = (asfloat(r6) * float4(0.0015553312f, 0.0015553312f, 0.0015553312f, 0.0015553312f));
        r6.xyzw = asuint((fxo_tmp_precise_s81)).xyzw;
        r6.xyzw = asuint((frac(asfloat(r6)))).xyzw;
        precise float4 fxo_tmp_precise_s82 = (asfloat(r8) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
        r8.xyzw = asuint((fxo_tmp_precise_s82)).xyzw;
        precise float4 fxo_tmp_precise_s83 = (asfloat(r6) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
        r6.xyzw = asuint((fxo_tmp_precise_s83)).xyzw;
        precise float4 fxo_precise_682 = (asfloat(r6) * asfloat(r6));
        r9.xyzw = asuint((fxo_precise_682)).xyzw;
        precise float4 fxo_tmp_precise_s84 = mad(asfloat(r8), asfloat(r8), asfloat(r9));
        r9.xyzw = asuint((fxo_tmp_precise_s84)).xyzw;
        r9.xyzw = asuint((rsqrt(asfloat(r9)))).xyzw;
        precise float4 fxo_tmp_precise_s85 = (asfloat(r8) * asfloat(r9));
        r8.xyzw = asuint((fxo_tmp_precise_s85)).xyzw;
        precise float4 fxo_tmp_precise_s86 = (asfloat(r6.xwyz) * asfloat(r9.xwyz));
        r6.xyzw = asuint((fxo_tmp_precise_s86)).xyzw;
        precise float4 fxo_tmp_precise_s87 = (asfloat(r7.yyww) * asfloat(r6.xzwy));
        r9.xyzw = asuint((fxo_tmp_precise_s87)).xyzw;
        precise float4 fxo_tmp_precise_s88 = mad(asfloat(r8), asfloat(r7.xzxz), asfloat(r9));
        r9.xyzw = asuint((fxo_tmp_precise_s88)).xyzw;
        r10.x = r9.xxxx.x;
        r10.y = r8.xxxx.y;
        r10.z = r6.xxxx.z;
        r11.x = r9.yyyy.x;
        r11.y = r8.yyyy.y;
        r11.z = r6.zzzz.z;
        precise float4 fxo_tmp_precise_s89 = ((-asfloat(r10.xyzx)) + asfloat(r11.xyzx));
        uint4 fxo_tmp_ssa_s90 = asuint((fxo_tmp_precise_s89));
        r11.xyz = fxo_tmp_ssa_s90.xyz;
        r12.zw = r9.zzzz.zw;
        r12.x = r8.zzzz.x;
        r12.y = r6.wwww.y;
        precise float4 fxo_tmp_precise_s91 = ((-asfloat(r10.xyzx)) + asfloat(r12.wxyw));
        uint4 fxo_tmp_ssa_s92 = asuint((fxo_tmp_precise_s91));
        r8.xyz = fxo_tmp_ssa_s92.xyz;
        r6.zw = r9.wwww.zw;
        r6.x = r8.wwww.x;
        precise float4 fxo_tmp_precise_s93 = ((-asfloat(r12)) + asfloat(r6));
        r6.xyzw = asuint((fxo_tmp_precise_s93)).xyzw;
        precise float4 fxo_tmp_precise_s94 = ((-asfloat(r11.yzxx)) + asfloat(r6));
        r6.xyzw = asuint((fxo_tmp_precise_s94)).xyzw;
        precise float4 fxo_tmp_precise_s95 = (asfloat(r7.xyxy) * asfloat(r7.xyxy));
        r9.xyzw = asuint((fxo_tmp_precise_s95)).xyzw;
        precise float4 fxo_tmp_precise_s96 = mad(asfloat(r7.xyxy), float4(6.0f, 6.0f, 0.0f, 0.0f), float4(-15.0f, -15.0f, 30.0f, 30.0f));
        r12.xyzw = asuint((fxo_tmp_precise_s96)).xyzw;
        precise float4 fxo_tmp_precise_s97 = mad(asfloat(r7.xyxy), asfloat(r12), float4(10.0f, 10.0f, -60.0f, -60.0f));
        r12.xyzw = asuint((fxo_tmp_precise_s97)).xyzw;
        precise float4 fxo_tmp_precise_s98 = mad(asfloat(r7.xyxy), asfloat(r12), float4(0.0f, 0.0f, 30.0f, 30.0f));
        r7.xyzw = asuint((fxo_tmp_precise_s98)).xyzw;
        precise float4 fxo_tmp_precise_s99 = (asfloat(r7) * asfloat(r9));
        r7.xyzw = asuint((fxo_tmp_precise_s99)).xyzw;
        precise float4 fxo_tmp_precise_s100 = mad(asfloat(r7.xxxx), asfloat(r11.yyyz), asfloat(r10.yyyz));
        uint4 fxo_tmp_ssa_s101 = asuint((fxo_tmp_precise_s100));
        r3.zw = fxo_tmp_ssa_s101.zw;
        precise float4 fxo_tmp_precise_s102 = mad(asfloat(r7.xxxx), asfloat(r6.xxxy), asfloat(r8.yyyz));
        uint4 fxo_tmp_ssa_s103 = asuint((fxo_tmp_precise_s102));
        r4.zw = fxo_tmp_ssa_s103.zw;
        precise float4 fxo_tmp_precise_s104 = mad(asfloat(r7.yyyy), asfloat(r4.zzzw), asfloat(r3.zzzw));
        uint4 fxo_tmp_ssa_s105 = asuint((fxo_tmp_precise_s104));
        r3.zw = fxo_tmp_ssa_s105.zw;
        r11.w = r8.xxxx.w;
        precise float4 fxo_tmp_precise_s106 = mad(asfloat(r7.yyyx), asfloat(r6.zzzw), asfloat(r11.xxxw));
        uint4 fxo_tmp_ssa_s107 = asuint((fxo_tmp_precise_s106));
        r4.zw = fxo_tmp_ssa_s107.zw;
        precise float4 fxo_tmp_precise_s108 = mad(asfloat(r7.zzzw), asfloat(r4.zzzw), asfloat(r3.zzzw));
        uint4 fxo_tmp_ssa_s109 = asuint((fxo_tmp_precise_s108));
        r3.zw = fxo_tmp_ssa_s109.zw;
        precise float4 fxo_precise_923 = (asfloat(r0.xxxx) * asfloat(r3.zzzw));
        uint4 fxo_ssa_923_0 = asuint((fxo_precise_923));
        r3.zw = fxo_ssa_923_0.zw;
        precise float4 fxo_tmp_precise_s110 = mad(asfloat(r3.zwzz), float4(1.4142135f, 1.4142135f, 0.0f, 0.0f), asfloat(r3.xyxx));
        uint4 fxo_tmp_ssa_s111 = asuint((fxo_tmp_precise_s110));
        r3.xy = fxo_tmp_ssa_s111.xy;
        precise float4 fxo_tmp_precise_s112 = (asfloat(r5.zwzw) + float4(0.0f, 0.0f, 1.0f, 1.0f));
        r5.xyzw = asuint((fxo_tmp_precise_s112)).xyzw;
        precise float4 fxo_tmp_precise_s113 = mad(asfloat(r1.zwzw), asfloat(r2.zzzz), (-asfloat(r5)));
        r6.xyzw = asuint((fxo_tmp_precise_s113)).xyzw;
        precise float4 fxo_precise_962 = (asfloat(r5) * float4(0.014084507f, 0.014084507f, 0.014084507f, 0.014084507f));
        r7.xyzw = asuint((fxo_precise_962)).xyzw;
        r7.xyzw = asuint((floor(asfloat(r7)))).xyzw;
        precise float4 fxo_precise_977 = mad((-asfloat(r7)), float4(71.0f, 71.0f, 71.0f, 71.0f), asfloat(r5));
        r5.xyzw = asuint((fxo_precise_977)).xyzw;
        precise float4 fxo_precise_990 = (asfloat(r5) + float4(26.0f, 161.0f, 26.0f, 161.0f));
        r5.xyzw = asuint((fxo_precise_990)).xyzw;
        precise float4 fxo_precise_1000 = (asfloat(r5) * asfloat(r5));
        r5.xyzw = asuint((fxo_precise_1000)).xyzw;
        precise float4 fxo_precise_1007 = (asfloat(r5.yyww) * asfloat(r5.xzxz));
        r5.xyzw = asuint((fxo_precise_1007)).xyzw;
        precise float4 fxo_precise_1014 = (asfloat(r5) * float4(0.0010513747f, 0.0010513747f, 0.0010513747f, 0.0010513747f));
        r7.xyzw = asuint((fxo_precise_1014)).xyzw;
        r7.xyzw = asuint((frac(asfloat(r7)))).xyzw;
        precise float4 fxo_precise_1029 = (asfloat(r5) * float4(0.0015553312f, 0.0015553312f, 0.0015553312f, 0.0015553312f));
        r5.xyzw = asuint((fxo_precise_1029)).xyzw;
        r5.xyzw = asuint((frac(asfloat(r5)))).xyzw;
        precise float4 fxo_precise_1044 = (asfloat(r7) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
        r7.xyzw = asuint((fxo_precise_1044)).xyzw;
        precise float4 fxo_precise_1054 = (asfloat(r5) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
        r5.xyzw = asuint((fxo_precise_1054)).xyzw;
        precise float4 fxo_precise_1064 = (asfloat(r5) * asfloat(r5));
        r8.xyzw = asuint((fxo_precise_1064)).xyzw;
        precise float4 fxo_precise_1071 = mad(asfloat(r7), asfloat(r7), asfloat(r8));
        r8.xyzw = asuint((fxo_precise_1071)).xyzw;
        r8.xyzw = asuint((rsqrt(asfloat(r8)))).xyzw;
        precise float4 fxo_precise_1085 = (asfloat(r7) * asfloat(r8));
        r7.xyzw = asuint((fxo_precise_1085)).xyzw;
        precise float4 fxo_precise_1092 = (asfloat(r5.xwyz) * asfloat(r8.xwyz));
        r5.xyzw = asuint((fxo_precise_1092)).xyzw;
        precise float4 fxo_precise_1099 = (asfloat(r6.yyww) * asfloat(r5.xzwy));
        r8.xyzw = asuint((fxo_precise_1099)).xyzw;
        precise float4 fxo_precise_1106 = mad(asfloat(r7), asfloat(r6.xzxz), asfloat(r8));
        r8.xyzw = asuint((fxo_precise_1106)).xyzw;
        r9.x = r8.xxxx.x;
        r9.y = r7.xxxx.y;
        r9.z = r5.xxxx.z;
        r10.x = r8.yyyy.x;
        r10.y = r7.yyyy.y;
        r10.z = r5.zzzz.z;
        precise float4 fxo_precise_1145 = ((-asfloat(r9.xyzx)) + asfloat(r10.xyzx));
        uint4 fxo_ssa_1145_0 = asuint((fxo_precise_1145));
        r10.xyz = fxo_ssa_1145_0.xyz;
        r11.zw = r8.zzzz.zw;
        r11.x = r7.zzzz.x;
        r11.y = r5.wwww.y;
        precise float4 fxo_precise_1168 = ((-asfloat(r9.xyzx)) + asfloat(r11.wxyw));
        uint4 fxo_ssa_1168_0 = asuint((fxo_precise_1168));
        r7.xyz = fxo_ssa_1168_0.xyz;
        r5.zw = r8.wwww.zw;
        r5.x = r7.wwww.x;
        precise float4 fxo_precise_1186 = ((-asfloat(r11)) + asfloat(r5));
        r5.xyzw = asuint((fxo_precise_1186)).xyzw;
        precise float4 fxo_precise_1194 = ((-asfloat(r10.yzxx)) + asfloat(r5));
        r5.xyzw = asuint((fxo_precise_1194)).xyzw;
        precise float4 fxo_precise_1202 = (asfloat(r6.xyxy) * asfloat(r6.xyxy));
        r8.xyzw = asuint((fxo_precise_1202)).xyzw;
        precise float4 fxo_precise_1209 = mad(asfloat(r6.xyxy), float4(6.0f, 6.0f, 0.0f, 0.0f), float4(-15.0f, -15.0f, 30.0f, 30.0f));
        r11.xyzw = asuint((fxo_precise_1209)).xyzw;
        precise float4 fxo_precise_1224 = mad(asfloat(r6.xyxy), asfloat(r11), float4(10.0f, 10.0f, -60.0f, -60.0f));
        r11.xyzw = asuint((fxo_precise_1224)).xyzw;
        precise float4 fxo_precise_1236 = mad(asfloat(r6.xyxy), asfloat(r11), float4(0.0f, 0.0f, 30.0f, 30.0f));
        r6.xyzw = asuint((fxo_precise_1236)).xyzw;
        precise float4 fxo_precise_1248 = (asfloat(r6) * asfloat(r8));
        r6.xyzw = asuint((fxo_precise_1248)).xyzw;
        precise float4 fxo_precise_1255 = mad(asfloat(r6.xxxx), asfloat(r10.yyyz), asfloat(r9.yyyz));
        uint4 fxo_ssa_1255_0 = asuint((fxo_precise_1255));
        r3.zw = fxo_ssa_1255_0.zw;
        precise float4 fxo_precise_1264 = mad(asfloat(r6.xxxx), asfloat(r5.xxxy), asfloat(r7.yyyz));
        uint4 fxo_ssa_1264_0 = asuint((fxo_precise_1264));
        r4.zw = fxo_ssa_1264_0.zw;
        precise float4 fxo_precise_1273 = mad(asfloat(r6.yyyy), asfloat(r4.zzzw), asfloat(r3.zzzw));
        uint4 fxo_ssa_1273_0 = asuint((fxo_precise_1273));
        r3.zw = fxo_ssa_1273_0.zw;
        r10.w = r7.xxxx.w;
        precise float4 fxo_precise_1287 = mad(asfloat(r6.yyyx), asfloat(r5.zzzw), asfloat(r10.xxxw));
        uint4 fxo_ssa_1287_0 = asuint((fxo_precise_1287));
        r4.zw = fxo_ssa_1287_0.zw;
        precise float4 fxo_precise_1296 = mad(asfloat(r6.zzzw), asfloat(r4.zzzw), asfloat(r3.zzzw));
        uint4 fxo_ssa_1296_0 = asuint((fxo_precise_1296));
        r3.zw = fxo_ssa_1296_0.zw;
        precise float4 fxo_precise_1305 = (asfloat(r0.xxxx) * asfloat(r3.zzzw));
        uint4 fxo_ssa_1305_0 = asuint((fxo_precise_1305));
        r3.zw = fxo_ssa_1305_0.zw;
        precise float4 fxo_tmp_precise_s114 = mad(asfloat(r3.zwzz), float4(1.4142135f, 1.4142135f, 0.0f, 0.0f), asfloat(r4.xyxx));
        uint4 fxo_tmp_ssa_s115 = asuint((fxo_tmp_precise_s114));
        r4.xy = fxo_tmp_ssa_s115.xy;
        precise float4 fxo_tmp_precise_s116 = (asfloat(r0.xxxx) + asfloat(r0.wwww));
        uint4 fxo_tmp_ssa_s117 = asuint((fxo_tmp_precise_s116));
        r0.w = fxo_tmp_ssa_s117.w;
        precise float4 fxo_tmp_precise_s118 = (asfloat(r0.xxxx) * float4(g_windNoiseParams.x, g_windNoiseParams.y, g_windNoiseParams.z, g_windNoiseParams.w).yyyy);
        uint4 fxo_tmp_ssa_s119 = asuint((fxo_tmp_precise_s118));
        r0.x = fxo_tmp_ssa_s119.x;
        precise float4 fxo_tmp_precise_s120 = (asfloat(r2.zzzz) * float4(g_windNoiseParams.x, g_windNoiseParams.y, g_windNoiseParams.z, g_windNoiseParams.w).zzzz);
        uint4 fxo_tmp_ssa_s121 = asuint((fxo_tmp_precise_s120));
        r2.z = fxo_tmp_ssa_s121.z;
        r2.w = (asint((r2.wwww + (1u).xxxx))).w;
    }
    precise float4 fxo_tmp_precise_s12 = ((-asfloat(r3.yyyy)) + asfloat(r4.xxxx));
    uint4 fxo_tmp_ssa_s13 = asuint((fxo_tmp_precise_s12));
    precise float4 fxo_tmp_precise_s14 = (asfloat(r2.xxxx) + (-asfloat(r4.yyyy)));
    uint4 fxo_tmp_ssa_s15 = asuint((fxo_tmp_precise_s14));
    precise float4 fxo_tmp_precise_s16 = ((-asfloat(r2.yyyy)) + asfloat(r3.xxxx));
    uint4 fxo_tmp_ssa_s17 = asuint((fxo_tmp_precise_s16));
    precise float4 fxo_tmp_precise_s18 = (asfloat(uint4(asuint(fxo_tmp_ssa_s13).x, asuint(fxo_tmp_ssa_s15).y, asuint(fxo_tmp_ssa_s17).z, asuint(fxo_tmp_ssa_s13).w)) / asfloat(r0.wwww));
    uint4 fxo_tmp_ssa_s19 = uint4(dispatchThreadID, 0u).xyzx;
    uint4 fxo_tmp_ssa_s20 = asuint(((0.0f).xxxx));
    uint4 fxo_tmp_ssa_s21 = asuint((g_windMapX.Load(asint(uint4(fxo_tmp_ssa_s19.x, fxo_tmp_ssa_s19.y, fxo_tmp_ssa_s19.z, fxo_tmp_ssa_s20.w))).xyzw));
    uint4 fxo_tmp_ssa_s22 = asuint((g_windMapY.Load(asint(uint4(fxo_tmp_ssa_s19.x, fxo_tmp_ssa_s19.y, fxo_tmp_ssa_s19.z, fxo_tmp_ssa_s20.w))).yxzw));
    uint4 fxo_tmp_ssa_s23 = asuint((g_windMapZ.Load(asint(uint4(fxo_tmp_ssa_s19.x, fxo_tmp_ssa_s19.y, fxo_tmp_ssa_s19.z, fxo_tmp_ssa_s20.w))).xyzw));
    uint4 fxo_tmp_ssa_s24 = asuint((float4(asint(uint4(fxo_tmp_ssa_s21.x, fxo_tmp_ssa_s22.y, fxo_tmp_ssa_s21.x, fxo_tmp_ssa_s21.x)))));
    uint4 fxo_tmp_ssa_s25 = asuint((float4(asint(uint4(fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x)))));
    precise float4 fxo_tmp_precise_s26 = (fxo_tmp_precise_s18 * float4(g_windNoiseParams.x, g_windNoiseParams.y, g_windNoiseParams.z, g_windNoiseParams.w).wwww);
    precise float4 fxo_tmp_precise_s27 = mad(asfloat(uint4(fxo_tmp_ssa_s24.x, fxo_tmp_ssa_s24.y, fxo_tmp_ssa_s25.z, fxo_tmp_ssa_s24.w)), float4(0.00024414062f, 0.00024414062f, 0.00024414062f, 0.00024414062f), fxo_tmp_precise_s26);
    g_combinedWindRW[uint3(dispatchThreadID.x, dispatchThreadID.y, dispatchThreadID.z)] = asfloat(asuint(fxo_tmp_precise_s27).xyzw.xyzw);
    r0.xyzw = asuint(fxo_tmp_precise_s27).xyzw;
    r1.x = fxo_tmp_ssa_s23.x;
    r1.yz = fxo_tmp_ssa_s19.yz;
    r1.w = fxo_tmp_ssa_s20.w;
    r2.x = fxo_tmp_ssa_s21.x;
    r2.y = fxo_tmp_ssa_s22.y;
    r3.xy = fxo_tmp_ssa_s24.xy;
    r3.z = fxo_tmp_ssa_s25.z;
    r3.w = fxo_tmp_ssa_s24.w;
    return;
}

[numthreads(8, 8, 8)]
void fxo_entry4(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;

    r0.xyz = asuint((asfloat(((asint(uint4(dispatchThreadID, 0u).xyzx) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xyz;
    uint4 fxo_tmp_expr_s1 = (asuint(r0.yyyy) | asuint(r0.xxxx));
    uint4 fxo_tmp_ssa_s2 = (asint((asuint(float4(asfloat(g_windMapDimensions.x), asfloat(g_windMapDimensions.y), asfloat(g_windMapDimensions.z), asfloat(g_windMapDimensions.w)).xxyz) + uint4(0u, 4294967295u, 4294967295u, 4294967295u))));
    uint4 fxo_tmp_ssa_s3 = (asuint(uint4(r0.z, r0.z, r0.z, r0.z)) | asuint(uint4(fxo_tmp_expr_s1.x, fxo_tmp_expr_s1.x, fxo_tmp_expr_s1.x, fxo_tmp_expr_s1.x)));
    r0.x = fxo_tmp_ssa_s3.x;
    r0.yzw = fxo_tmp_ssa_s2.yzw;
    r0.yzw = asuint((asfloat(((asint(r0.yyzw) == asint(uint4(dispatchThreadID, 0u).xxyz))) ? 0xffffffffu : 0u))).yzw;
    uint4 fxo_tmp_expr_s4 = (asuint(r0.zzzz) | asuint(r0.yyyy));
    uint4 fxo_tmp_expr_s5 = uint4(r0.w, r0.w, r0.w, r0.w);
    uint4 fxo_tmp_expr_s6 = uint4(fxo_tmp_expr_s4.y, fxo_tmp_expr_s4.y, fxo_tmp_expr_s4.y, fxo_tmp_expr_s4.y);
    uint4 fxo_tmp_expr_s7 = (asuint(fxo_tmp_expr_s5) | asuint(fxo_tmp_expr_s6));
    uint4 fxo_tmp_ssa_s8 = (asuint(uint4(fxo_tmp_expr_s7.y, fxo_tmp_expr_s7.y, fxo_tmp_expr_s7.y, fxo_tmp_expr_s7.y)) | asuint(uint4(r0.x, r0.x, r0.x, r0.x)));
    uint4 fxo_tmp_ssa_s9 = (asuint(uint4(r0.w, r0.w, r0.w, r0.w)) | asuint(uint4(fxo_tmp_expr_s4.y, fxo_tmp_expr_s4.y, fxo_tmp_expr_s4.y, fxo_tmp_expr_s4.y)));
    r0.x = fxo_tmp_ssa_s8.x;
    r0.y = fxo_tmp_ssa_s9.y;
    if (asuint((r0.xxxx).x) != 0u) {
        g_diffusionTarget[uint3(dispatchThreadID.x, dispatchThreadID.y, dispatchThreadID.z)] = (asint(uint4(0u, 0u, 0u, 0u))).x;
        return;
    }
    uint4 fxo_ssa_115_0 = asuint(((0.0f).xxxx));
    uint4 fxo_ssa_120_0 = asuint((g_prevDiffusionTarget.Load(asint(uint4(asint((uint4(dispatchThreadID, 0u).xyzx + uint4(4294967295u, 0u, 0u, 0u))).x, asint((uint4(dispatchThreadID, 0u).xyzx + uint4(4294967295u, 0u, 0u, 0u))).y, asint((uint4(dispatchThreadID, 0u).xyzx + uint4(4294967295u, 0u, 0u, 0u))).z, fxo_ssa_115_0.w))).xyzw));
    uint4 fxo_ssa_129_0 = asuint((float4(asint(uint4(fxo_ssa_120_0.x, fxo_ssa_120_0.x, fxo_ssa_120_0.x, fxo_ssa_120_0.x)))));
    precise float4 fxo_precise_134 = (asfloat(uint4(fxo_ssa_129_0.x, fxo_ssa_129_0.x, fxo_ssa_129_0.x, fxo_ssa_129_0.x)) * (0.00024414062f).xxxx);
    uint4 fxo_ssa_134_0 = asuint((fxo_precise_134));
    uint4 fxo_ssa_150_0 = asuint(((0.0f).xxxx));
    uint4 fxo_ssa_155_0 = asuint((g_prevDiffusionTarget.Load(asint(uint4(asint((uint4(dispatchThreadID, 0u).xyzx + uint4(1u, 0u, 0u, 0u))).x, asint((uint4(dispatchThreadID, 0u).xyzx + uint4(1u, 0u, 0u, 0u))).y, asint((uint4(dispatchThreadID, 0u).xyzx + uint4(1u, 0u, 0u, 0u))).z, fxo_ssa_150_0.w))).yxzw));
    uint4 fxo_ssa_164_0 = asuint((float4(asint(uint4(fxo_ssa_155_0.y, fxo_ssa_155_0.y, fxo_ssa_155_0.y, fxo_ssa_155_0.y)))));
    precise float4 fxo_precise_169 = (asfloat(uint4(fxo_ssa_164_0.y, fxo_ssa_164_0.y, fxo_ssa_164_0.y, fxo_ssa_164_0.y)) * (0.00024414062f).xxxx);
    uint4 fxo_ssa_169_0 = asuint((fxo_precise_169));
    uint4 fxo_ssa_185_0 = asuint(((0.0f).xxxx));
    uint4 fxo_ssa_190_0 = asuint((g_prevDiffusionTarget.Load(asint(uint4(asint((uint4(dispatchThreadID, 0u).xyzx + uint4(0u, 4294967295u, 0u, 0u))).x, asint((uint4(dispatchThreadID, 0u).xyzx + uint4(0u, 4294967295u, 0u, 0u))).y, asint((uint4(dispatchThreadID, 0u).xyzx + uint4(0u, 4294967295u, 0u, 0u))).z, fxo_ssa_185_0.w))).yzxw));
    uint4 fxo_ssa_199_0 = asuint((float4(asint(uint4(fxo_ssa_190_0.z, fxo_ssa_190_0.z, fxo_ssa_190_0.z, fxo_ssa_190_0.z)))));
    precise float4 fxo_precise_204 = (asfloat(uint4(fxo_ssa_199_0.z, fxo_ssa_199_0.z, fxo_ssa_199_0.z, fxo_ssa_199_0.z)) * (0.00024414062f).xxxx);
    uint4 fxo_ssa_204_0 = asuint((fxo_precise_204));
    uint4 fxo_ssa_220_0 = asuint(((0.0f).xxxx));
    uint4 fxo_ssa_225_0 = asuint((g_prevDiffusionTarget.Load(asint(uint4(asint((uint4(dispatchThreadID, 0u).xyzx + uint4(0u, 1u, 0u, 0u))).x, asint((uint4(dispatchThreadID, 0u).xyzx + uint4(0u, 1u, 0u, 0u))).y, asint((uint4(dispatchThreadID, 0u).xyzx + uint4(0u, 1u, 0u, 0u))).z, fxo_ssa_220_0.w))).yzwx));
    uint4 fxo_ssa_234_0 = asuint((float4(asint(uint4(fxo_ssa_225_0.w, fxo_ssa_225_0.w, fxo_ssa_225_0.w, fxo_ssa_225_0.w)))));
    precise float4 fxo_precise_239 = (asfloat(uint4(fxo_ssa_234_0.w, fxo_ssa_234_0.w, fxo_ssa_234_0.w, fxo_ssa_234_0.w)) * (0.00024414062f).xxxx);
    uint4 fxo_ssa_239_0 = asuint((fxo_precise_239));
    uint4 fxo_ssa_255_0 = asuint(((0.0f).xxxx));
    uint4 fxo_ssa_260_0 = asuint((g_prevDiffusionTarget.Load(asint(uint4(asint((uint4(dispatchThreadID, 0u).xyzx + uint4(0u, 0u, 4294967295u, 0u))).x, asint((uint4(dispatchThreadID, 0u).xyzx + uint4(0u, 0u, 4294967295u, 0u))).y, asint((uint4(dispatchThreadID, 0u).xyzx + uint4(0u, 0u, 4294967295u, 0u))).z, fxo_ssa_255_0.w))).xyzw));
    uint4 fxo_ssa_269_0 = asuint((float4(asint(uint4(fxo_ssa_260_0.x, fxo_ssa_260_0.x, fxo_ssa_260_0.x, fxo_ssa_260_0.x)))));
    precise float4 fxo_precise_274 = (asfloat(uint4(fxo_ssa_269_0.x, fxo_ssa_269_0.x, fxo_ssa_269_0.x, fxo_ssa_269_0.x)) * (0.00024414062f).xxxx);
    uint4 fxo_ssa_274_0 = asuint((fxo_precise_274));
    uint4 fxo_ssa_290_0 = asuint(((0.0f).xxxx));
    uint4 fxo_ssa_295_0 = asuint((g_prevDiffusionTarget.Load(asint(uint4(asint((uint4(dispatchThreadID, 0u).xyzx + uint4(0u, 0u, 1u, 0u))).x, asint((uint4(dispatchThreadID, 0u).xyzx + uint4(0u, 0u, 1u, 0u))).y, asint((uint4(dispatchThreadID, 0u).xyzx + uint4(0u, 0u, 1u, 0u))).z, fxo_ssa_290_0.w))).yxzw));
    uint4 fxo_ssa_304_0 = asuint((float4(asint(uint4(fxo_ssa_295_0.y, fxo_ssa_295_0.y, fxo_ssa_295_0.y, fxo_ssa_295_0.y)))));
    precise float4 fxo_precise_309 = (asfloat(uint4(fxo_ssa_304_0.y, fxo_ssa_304_0.y, fxo_ssa_304_0.y, fxo_ssa_304_0.y)) * (0.00024414062f).xxxx);
    uint4 fxo_ssa_309_0 = asuint((fxo_precise_309));
    uint4 fxo_tmp_ssa_s35 = uint4(dispatchThreadID, 0u).xyzx;
    uint4 fxo_ssa_320_0 = asuint(((0.0f).xxxx));
    uint4 fxo_ssa_325_0 = asuint((g_prevDiffusionTarget.Load(asint(uint4(fxo_tmp_ssa_s35.x, fxo_tmp_ssa_s35.y, fxo_tmp_ssa_s35.z, fxo_ssa_320_0.w))).yzxw));
    uint4 fxo_ssa_334_0 = asuint((float4(asint(uint4(fxo_ssa_325_0.z, fxo_ssa_325_0.z, fxo_ssa_325_0.z, fxo_ssa_325_0.z)))));
    precise float4 fxo_precise_339 = (asfloat(uint4(fxo_ssa_334_0.z, fxo_ssa_334_0.z, fxo_ssa_334_0.z, fxo_ssa_334_0.z)) * (0.00024414062f).xxxx);
    uint4 fxo_ssa_339_0 = asuint((fxo_precise_339));
    precise float4 fxo_tmp_precise_s40 = saturate((float4(g_time.x, g_time.y, g_time.z, g_time.w).wwww * float4(g_simulationParams.x, g_simulationParams.y, g_simulationParams.z, g_simulationParams.w).xxxx));
    uint4 fxo_tmp_ssa_s41 = asuint((fxo_tmp_precise_s40));
    uint fxo_expr_5 = asuint(fxo_ssa_169_0).y;
    uint fxo_expr_6 = asuint(fxo_ssa_134_0).x;
    precise float4 fxo_precise_355 = (asfloat(uint4(fxo_expr_5, fxo_expr_5, fxo_expr_5, fxo_expr_5)) + asfloat(uint4(fxo_expr_6, fxo_expr_6, fxo_expr_6, fxo_expr_6)));
    uint4 fxo_ssa_355_0 = asuint((fxo_precise_355));
    uint fxo_expr_7 = asuint(fxo_ssa_204_0).z;
    uint fxo_expr_8 = asuint(fxo_ssa_355_0).x;
    precise float4 fxo_precise_362 = (asfloat(uint4(fxo_expr_7, fxo_expr_7, fxo_expr_7, fxo_expr_7)) + asfloat(uint4(fxo_expr_8, fxo_expr_8, fxo_expr_8, fxo_expr_8)));
    uint4 fxo_ssa_362_0 = asuint((fxo_precise_362));
    uint fxo_expr_9 = asuint(fxo_ssa_239_0).w;
    precise float4 fxo_precise_369 = (asfloat(uint4(fxo_expr_9, fxo_expr_9, fxo_expr_9, fxo_expr_9)) + asfloat(uint4(asuint(fxo_ssa_362_0).x, asuint(fxo_ssa_362_0).x, asuint(fxo_ssa_362_0).x, asuint(fxo_ssa_362_0).x)));
    uint4 fxo_ssa_369_0 = asuint((fxo_precise_369));
    precise float4 fxo_precise_376 = (asfloat(uint4(asuint(fxo_ssa_274_0).x, asuint(fxo_ssa_274_0).x, asuint(fxo_ssa_274_0).x, asuint(fxo_ssa_274_0).x)) + asfloat(uint4(asuint(fxo_ssa_369_0).x, asuint(fxo_ssa_369_0).x, asuint(fxo_ssa_369_0).x, asuint(fxo_ssa_369_0).x)));
    uint4 fxo_ssa_376_0 = asuint((fxo_precise_376));
    precise float4 fxo_precise_383 = (asfloat(uint4(asuint(fxo_ssa_309_0).y, asuint(fxo_ssa_309_0).y, asuint(fxo_ssa_309_0).y, asuint(fxo_ssa_309_0).y)) + asfloat(uint4(asuint(fxo_ssa_376_0).x, asuint(fxo_ssa_376_0).x, asuint(fxo_ssa_376_0).x, asuint(fxo_ssa_376_0).x)));
    uint4 fxo_ssa_383_0 = asuint((fxo_precise_383));
    precise float4 fxo_precise_390 = (asfloat(uint4(asuint(fxo_ssa_339_0).z, asuint(fxo_ssa_339_0).z, asuint(fxo_ssa_339_0).z, asuint(fxo_ssa_339_0).z)) * (6.0f).xxxx);
    uint4 fxo_ssa_390_0 = asuint((fxo_precise_390));
    precise float4 fxo_precise_397 = ((-asfloat(uint4(asuint(fxo_ssa_390_0).y, asuint(fxo_ssa_390_0).y, asuint(fxo_ssa_390_0).y, asuint(fxo_ssa_390_0).y))) + asfloat(uint4(asuint(fxo_ssa_383_0).x, asuint(fxo_ssa_383_0).x, asuint(fxo_ssa_383_0).x, asuint(fxo_ssa_383_0).x)));
    uint4 fxo_ssa_397_0 = asuint((fxo_precise_397));
    precise float4 fxo_precise_405 = (asfloat(uint4(asuint(fxo_ssa_397_0).x, asuint(fxo_ssa_397_0).x, asuint(fxo_ssa_397_0).x, asuint(fxo_ssa_397_0).x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).w)));
    uint4 fxo_ssa_405_0 = asuint((fxo_precise_405));
    precise float4 fxo_precise_412 = (asfloat(uint4(asuint(fxo_ssa_405_0).x, asuint(fxo_ssa_405_0).x, asuint(fxo_ssa_405_0).x, asuint(fxo_ssa_405_0).x)) + asfloat(uint4(asuint(fxo_ssa_339_0).z, asuint(fxo_ssa_339_0).z, asuint(fxo_ssa_339_0).z, asuint(fxo_ssa_339_0).z)));
    uint4 fxo_ssa_412_0 = asuint((fxo_precise_412));
    precise float4 fxo_tmp_precise_s65 = (asfloat(uint4(asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).w)) + (1.0f).xxxx);
    uint4 fxo_tmp_ssa_s66 = asuint((fxo_tmp_precise_s65));
    precise float4 fxo_precise_426 = (asfloat(uint4(asuint(fxo_ssa_412_0).x, asuint(fxo_ssa_412_0).x, asuint(fxo_ssa_412_0).x, asuint(fxo_ssa_412_0).x)) / asfloat(uint4(asuint(fxo_tmp_ssa_s66).y, asuint(fxo_tmp_ssa_s66).y, asuint(fxo_tmp_ssa_s66).y, asuint(fxo_tmp_ssa_s66).y)));
    uint4 fxo_ssa_426_0 = asuint((fxo_precise_426));
    r0.x = asuint(fxo_ssa_426_0).x;
    r0.y = asuint(fxo_tmp_ssa_s66).y;
    r0.z = asuint(fxo_ssa_204_0).z;
    r0.w = asuint(fxo_ssa_239_0).w;
    r1.x = asuint(fxo_ssa_274_0).x;
    r1.y = asuint(fxo_ssa_309_0).y;
    r1.z = asuint(fxo_ssa_339_0).z;
    r1.w = asuint(fxo_tmp_ssa_s41).w;
    r2.xyz = fxo_tmp_ssa_s35.xyz;
    r2.w = fxo_ssa_320_0.w;
    r0.y = ((r0.xxxx & (2147483647u).xxxx)).y;
    r0.z = asuint((asfloat(((asint(r0.yyyy) == asint((2139095040u).xxxx))) ? 0xffffffffu : 0u))).z;
    uint4 fxo_tmp_expr_s69 = asuint((2139095040u).xxxx);
    bool4 fxo_tmp_expr_s70 = (fxo_tmp_expr_s69 < asuint(r0.yyyy));
    float4 fxo_tmp_expr_s71 = asfloat((fxo_tmp_expr_s70) ? 0xffffffffu : 0u);
    precise float4 fxo_tmp_precise_s72 = (asfloat(uint4(r0.x, r0.x, r0.x, r0.x)) * (4096.0f).xxxx);
    uint4 fxo_tmp_ssa_s73 = asuint((fxo_tmp_precise_s72));
    uint4 fxo_tmp_ssa_s74 = asuint((asfloat(int4(asfloat(uint4(asuint(fxo_tmp_ssa_s73).x, asuint(fxo_tmp_ssa_s73).x, asuint(fxo_tmp_ssa_s73).x, asuint(fxo_tmp_ssa_s73).x))))));
    uint4 fxo_tmp_expr_s75 = asuint(fxo_tmp_expr_s71);
    uint4 fxo_tmp_expr_s76 = uint4(fxo_tmp_expr_s75.y, fxo_tmp_expr_s75.y, fxo_tmp_expr_s75.y, fxo_tmp_expr_s75.y);
    uint4 fxo_tmp_expr_s77 = uint4(r0.z, r0.z, r0.z, r0.z);
    uint4 fxo_tmp_expr_s78 = (asuint(fxo_tmp_expr_s76) | asuint(fxo_tmp_expr_s77));
    uint4 fxo_tmp_ssa_s79 = asuint((asuint(asfloat(uint4(fxo_tmp_expr_s78.y, fxo_tmp_expr_s78.y, fxo_tmp_expr_s78.y, fxo_tmp_expr_s78.y))) != 0u ? (0.0f).xxxx : asfloat(uint4(fxo_tmp_ssa_s74.x, fxo_tmp_ssa_s74.x, fxo_tmp_ssa_s74.x, fxo_tmp_ssa_s74.x))));
    g_diffusionTarget[uint3(dispatchThreadID.x, dispatchThreadID.y, dispatchThreadID.z)] = (asint(uint4(fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x))).x;
    uint4 fxo_tmp_ssa_s80 = (asuint(uint4(asuint(fxo_tmp_expr_s71).y, asuint(fxo_tmp_expr_s71).y, asuint(fxo_tmp_expr_s71).y, asuint(fxo_tmp_expr_s71).y)) | asuint(uint4(r0.z, r0.z, r0.z, r0.z)));
    r0.x = fxo_tmp_ssa_s79.x;
    r0.y = fxo_tmp_ssa_s80.y;
    return;
}

[numthreads(8, 8, 8)]
void fxo_entry5(uint3 dispatchThreadID : SV_DispatchThreadID)
{

    g_windMapXRW[uint3(dispatchThreadID.x, dispatchThreadID.y, dispatchThreadID.z)] = (asint(uint4(0u, 0u, 0u, 0u))).x;
    g_windMapYRW[uint3(dispatchThreadID.x, dispatchThreadID.y, dispatchThreadID.z)] = (asint(uint4(0u, 0u, 0u, 0u))).x;
    g_windMapZRW[uint3(dispatchThreadID.x, dispatchThreadID.y, dispatchThreadID.z)] = (asint(uint4(0u, 0u, 0u, 0u))).x;
    return;
}

[numthreads(8, 8, 8)]
void fxo_entry6(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((((float4)asfloat(asuint(g_windMapXRW[asint(asuint(uint4(dispatchThreadID, 0u).xyzz)).xyz]))).xyzw));
    uint4 fxo_tmp_ssa_s2 = uint4(dispatchThreadID, 0u).xyzx;
    uint4 fxo_tmp_ssa_s3 = asuint(((0.0f).xxxx));
    uint4 fxo_tmp_ssa_s4 = asuint((g_windMapX.Load(asint(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s3.w))).yxzw));
    g_windMapXRW[uint3(dispatchThreadID.x, dispatchThreadID.y, dispatchThreadID.z)] = (asint(uint4(asint((uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y) + uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))).x, asint((uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y) + uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))).x, asint((uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y) + uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))).x, asint((uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y) + uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))).x))).x;
    uint4 fxo_tmp_ssa_s5 = asuint((((float4)asfloat(asuint(g_windMapYRW[asint(asuint(uint4(dispatchThreadID, 0u).xyzz)).xyz]))).xyzw));
    uint4 fxo_tmp_ssa_s6 = asuint((g_windMapY.Load(asint(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s3.w))).yxzw));
    uint4 fxo_tmp_ssa_s7 = asuint((g_windMapZ.Load(asint(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s3.w))).yzxw));
    g_windMapYRW[uint3(dispatchThreadID.x, dispatchThreadID.y, dispatchThreadID.z)] = (asint(uint4(asint((uint4(fxo_tmp_ssa_s6.y, fxo_tmp_ssa_s6.y, fxo_tmp_ssa_s6.y, fxo_tmp_ssa_s6.y) + uint4(fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x))).x, asint((uint4(fxo_tmp_ssa_s6.y, fxo_tmp_ssa_s6.y, fxo_tmp_ssa_s6.y, fxo_tmp_ssa_s6.y) + uint4(fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x))).x, asint((uint4(fxo_tmp_ssa_s6.y, fxo_tmp_ssa_s6.y, fxo_tmp_ssa_s6.y, fxo_tmp_ssa_s6.y) + uint4(fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x))).x, asint((uint4(fxo_tmp_ssa_s6.y, fxo_tmp_ssa_s6.y, fxo_tmp_ssa_s6.y, fxo_tmp_ssa_s6.y) + uint4(fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x))).x))).x;
    uint4 fxo_tmp_ssa_s8 = asuint((((float4)asfloat(asuint(g_windMapZRW[asint(asuint(uint4(dispatchThreadID, 0u).xyzz)).xyz]))).xyzw));
    g_windMapZRW[uint3(dispatchThreadID.x, dispatchThreadID.y, dispatchThreadID.z)] = (asint(uint4(asint((uint4(fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s7.z) + uint4(fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x))).x, asint((uint4(fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s7.z) + uint4(fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x))).x, asint((uint4(fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s7.z) + uint4(fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x))).x, asint((uint4(fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s7.z) + uint4(fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x))).x))).x;
    r0.x = asuint(asint((uint4(fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s7.z) + uint4(fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x)))).x;
    r0.y = fxo_tmp_ssa_s6.y;
    r0.z = fxo_tmp_ssa_s7.z;
    r1.xyz = fxo_tmp_ssa_s2.xyz;
    r1.w = fxo_tmp_ssa_s3.w;
    return;
}

[numthreads(8, 8, 8)]
void fxo_entry7(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    uint4 fxo_tmp_ssa_s1 = (asint((uint4(dispatchThreadID, 0u).xyzx + asuint(float4(asfloat(g_cameraShift.x), asfloat(g_cameraShift.y), asfloat(g_cameraShift.z), asfloat(g_cameraShift.w)).xyzx))));
    r0.xyz = fxo_tmp_ssa_s1.xyz;
    r1.xyz = asuint(asfloat(((asint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.x)) >= asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u)).xyz;
    r1.x = ((r1.yyyy & r1.xxxx)).x;
    r1.x = ((r1.zzzz & r1.xxxx)).x;
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(((asint(r0.xxyz) < asint(asuint(float4(asfloat(g_windMapDimensions.x), asfloat(g_windMapDimensions.y), asfloat(g_windMapDimensions.z), asfloat(g_windMapDimensions.w)).xxyz)))) ? 0xffffffffu : 0u)));
    r1.yzw = fxo_tmp_ssa_s2.yzw;
    r1.y = ((r1.zzzz & r1.yyyy)).y;
    r1.y = ((r1.wwww & r1.yyyy)).y;
    r1.x = ((r1.yyyy & r1.xxxx)).x;
    if (asuint((r1.xxxx).x) != 0u) {
        r0.w = asuint(((0.0f).xxxx)).w;
        r0.x = asuint((g_prevDiffusionTarget.Load(asint(r0.xyzw)).xyzw)).x;
        g_diffusionTarget[uint3(dispatchThreadID.x, dispatchThreadID.y, dispatchThreadID.z)] = (asint(r0.xxxx)).x;
    }
    else {
        g_diffusionTarget[uint3(dispatchThreadID.x, dispatchThreadID.y, dispatchThreadID.z)] = (asint(uint4(0u, 0u, 0u, 0u))).x;
    }
    return;
}

technique AdvectForward
{
    pass Pass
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
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        ComputeShader = compile cs_5_0 fxo_entry0(g_advectionChannel);
    }
}

technique AdvectReverse
{
    pass Pass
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
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        ComputeShader = compile cs_5_0 fxo_entry1(g_advectionChannel);
    }
}

technique Clone
{
    pass Pass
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
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        ComputeShader = compile cs_5_0 fxo_entry2();
    }
}

technique Combine
{
    pass Pass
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
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        ComputeShader = compile cs_5_0 fxo_entry3();
    }
}

technique DiffuseX
{
    pass Pass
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
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        ComputeShader = compile cs_5_0 fxo_entry4();
    }
}

technique Init
{
    pass Pass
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
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        ComputeShader = compile cs_5_0 fxo_entry5();
    }
}

technique InjectForce
{
    pass Pass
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
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        ComputeShader = compile cs_5_0 fxo_entry6();
    }
}

technique Shift
{
    pass Pass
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
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        ComputeShader = compile cs_5_0 fxo_entry7();
    }
}

