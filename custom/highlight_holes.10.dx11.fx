// Decompiled by fxopack.

struct fxo_geometry_input_1 { float4 field0 : SV_Position0; float field1 : TEXCOORD0; };
struct fxo_geometry_output_1 { float4 field0 : SV_Position0; float field1 : TEXCOORD0; };
struct FogParams
{
    float4 m_densityHeightFalloffDistance;
    float4 m_colorEdgeFog;
    float4 m_scatterColorSunExp;
    float4 m_outerBB;
    float4 m_innerBB;
    float4 m_scatterStartEnabled;
    float4 m_centerPosition;
};

struct PBRParams
{
    float mossDirectMult;
    float mossIndirectMult;
    float mossSheenFactor;
    float mossGrassSheenFactor;
    float3 mossAddColor;
    float mossAddColorTint;
    float mossIndirectBRDFFactor;
    float mossMinMaskMult;
    float mossMaxMaskMult;
    float snowDirectMult;
    float3 snowScatterColor;
    float snowScatterColorTint;
    float snowIndirectMultShittySS;
    float snowIndirectMultBase;
    float snowIndirectBRDFFactor;
    float snowMinMaskMult;
    float snowMaxMaskMult;
    int shadingModel;
    float padding0;
    float padding1;
};

struct AlbedoParams
{
    float4 baseColor;
    float4 params;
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
    float3 m_dir;
    float padding;
};

struct PSLightMult
{
    float m_PsDirLightMultDeferred;
    float m_PsIndirLightMultDeferred;
    float m_PsDirLightMultForward;
    float m_PsIndirLightMultForward;
    float m_PsIllumMultDeferred;
    float m_PsIllumMultForward;
    float m_PsRibbonMultDeferred;
    float m_PsRibbonMultForward;
};

struct AtlasDesc
{
    float4 bound;
    float4 grid;
    float4 tex;
};

struct PointLight
{
    float4 position;
    float4 colour;
    float4 areaRadius;
};

struct SpotLight
{
    float4 position;
    float4 colour;
    float4 attenuation;
    float4 orientation;
};

shared ubuffer PerFrame
{
    float g_volumetricEffectsMul : VolumetricEffectsMul;
    float g_sunVisibility : SunVisibility;
    int g_lightingQuality : LightingQuality;
    bool g_writeGBufferVelocityBranch : WriteGBufferVelocityBranch;
    float4 g_textureQuality : TextureQuality;
    float4 g_time : Time;
    float4 g_TAAParams : TAAParams;
    float4x4 g_reprojectionMat : ReprojectionMat;
    float4 g_DRRParams : DRRParams;
    FogParams g_fogParams : FogParams;
    PBRParams g_pbrParams : PBRParams;
    AlbedoParams g_albedoParams : AlbedoParams;
    WindParamsPack g_windParams : WindParams;
    float4 g_HDRParams : HDRParams = float4(0.0, 1.0, 1.0, 1.0);
    float4 g_gammaCorrection : GammaCorrection = float4(1.0, 1.0, 0.0, 0.0);
    float4 g_shadowBlendParams : ShadowBlendParams;
    float4 g_asmParams : AsmParams;
    float4 g_specularParams : SpecularParams;
    float4 g_PMREMSettings : PMREMSettings;
    float4 g_flakesParams : FlakesParams;
    float4 g_SSRparams : SSRparams;
    float4x4 g_SSAOParams : SSAOParams;
    SunLight g_sunLight : SunLight;
    PSLightMult g_PSLightMult : PSLightMult;
    float4 g_shGridSize : SHGridSize;
    float g_shGridFade : SHGridFade;
    float4 g_sh9[7] : REM_SH9;
    float4 g_remSHParams : REM_SH_PARAMS;
    float4 g_envDirtColor : DirtColor;
    float4x4 g_forceFieldMatrix : ForceFieldMatrix;
    float4x4 g_forceFieldPrevMatrix : ForceFieldPrevMatrix;
    AtlasDesc g_atlasDescHM : TerrainAtlasDescHM;
    float4 g_worldXZBounds : WorldXZBounds;
    float4 g_clusterUVSize : ClusterUVSize;
    bool g_enableEnvironmentDependentEmission : EnableEnvironmentDependentEmission;
    float g_lodLinearBias : LodLinearBias;
    float4 g_pyrometerParams : PyrometerParams;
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
    float4 g_lodCameraPos : LodCameraPos;
    float3 g_cameraDir : CameraDir;
    float4 g_farNearPlane : FarNearPlanes;
    float4 g_farPlane : FarPlane;
    float4 g_shadowAlgoParams : ShadowAlgoParams;
    float4 g_clipPlane : ClipPlane;
    bool g_clipPlaneEnable : ClipPlaneEnable;
    float4 g_viewPort : ViewPort;
};

ubuffer PerObject
{
    PointLight g_globalOmniLights[128] : GlobalOmniLights;
    SpotLight g_globalSpotLights[128] : GlobalSpotLights;
};

// --- loose global constants ($Globals) ---
int4 g_instancingParams : InstancingParams;
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
uint g_objectID : ObjectID;
float4x4 g_transform;
float4 g_color;
float g_edgeCutoff;
float g_edgeThickness;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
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
selection int texAddressMode < bool exposed = true; string name = "Texture Address Mode"; string desc = "D3D Texture Adress Mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Wrap', 1);
('Mirror', 2);
('Clamp', 3);"; > = 1 : [1, 2, 3];
selection bool g_depthAccess = true : [true, false];

shared Texture2D g_GBufferChannel0 : GBufferChannel0;
shared Texture2D g_GBufferChannel1 : GBufferChannel1;
shared Texture2D g_GBufferChannel2 : GBufferChannel2;
shared Texture2D g_GBufferChannel3 : GBufferChannel3;
shared Texture2D g_PMREM : PMREM;
shared Texture2D g_EnvBRDFLut : EnvBRDFLut;
shared Texture2D g_normalsGGXRough : NormalsGGXRough;
shared Texture2D g_hierarchicalZMap : HierarchicalZMap;
shared Texture2D g_staticDirtNormalMap : StaticDirtNormal;
shared Texture2D g_hammersleyLUT : HammersleyLUT;
shared Texture2D g_noiseMap : NoiseMap;
shared Texture2D g_blueNoiseMap : BlueNoiseMap;
shared Texture2D g_ditherMap : DitherMap;
shared Texture2D g_bitwiseLUTMap : BitwiseLUTMap;
shared Texture2D g_speedTreeMaterialsMap : SpeedTreeMaterials;
shared Texture2D g_speedTreePropertyAtlas : SpeedTreeProperties;
shared Texture2D g_ssShadowMap : ShadowScreenSpaceMap;
shared Texture2D g_depthBasedEffectsTexture : DepthBasedEffectsTexture;
shared Texture2D g_SSRMap : SSRmap;
shared Texture2D g_SSRSourceMap : SSRSourcemap;
shared Texture2D g_asmIndexTexture : AsmIndexTexture;
shared Texture2D g_asmDistantIndexTexture : AsmDistantIndexTexture;
shared Texture2D g_asmDemTexture : AsmDemTexture;
shared Texture2D g_asmDepthAtlasTexture : AsmDepthAtlasTexture;
shared Texture2D g_vsmDepthAtlasTexture : VsmDepthAtlasTexture;
shared Texture3D g_shGrid3D : SHGrid;
shared Texture3D g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer g_lightIndexList : LightIndexList;
Buffer g_instancingStream : InstancingStream;
shared Texture2D g_forceFieldTexture : ForceFieldTexture;
shared Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
shared Texture2D g_atlasTilesHM : TerrainAtlasHM;
shared Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
shared Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
shared Texture2D g_avgLumTex : AvgLumMap;

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float texcoord0 : TEXCOORD0;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint sv_instanceid0 : SV_InstanceID0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    int3 value1 = value + int3(1, 2, 3);
    float4 instancingStreamSample = g_instancingStream.Load(value);
    float4 instancingStreamSample1 = g_instancingStream.Load(value1.y);
    float4 instancingStreamSample2 = g_instancingStream.Load(value1.z);
    float4 instancingStreamSample3 = g_instancingStream.Load(value1.x);

    output.sv_position0 = dot(float3(input.position0.xy, 1.0),
        float3(instancingStreamSample.w, instancingStreamSample3.w, 1.0)) * g_viewProjMat[3]
        + mul(float3(dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.x, instancingStreamSample3.x, instancingStreamSample1.x,
        instancingStreamSample2.x)),
        dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.y, instancingStreamSample3.y, instancingStreamSample1.y,
        instancingStreamSample2.y)),
        dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.z, instancingStreamSample3.z, instancingStreamSample1.z,
        instancingStreamSample2.z))), (float3x4)g_viewProjMat);
    output.texcoord0 = input.position0.y;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;

    if (g_edgeCutoff < input.texcoord0 + 0.0001)
    {
        discard;
    }

    output.sv_target0 = g_color;

    return output;
}


[maxvertexcount(6)]
void fxo_entry2(line fxo_geometry_input_1 vertices[2], inout TriangleStream<fxo_geometry_output_1> geometryStream)
{
    float4 v0[2];
    float4 v1[2];
    float4 o0 = 0;
    float4 o1 = 0;
    fxo_geometry_output_1 stageVertex;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;

    v0[0].xyzw = vertices[0].field0;
    v0[1].xyzw = vertices[1].field0;
    v1[0].x = vertices[0].field1;
    v1[1].x = vertices[1].field1;

    uint4 fxo_ssa_32_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    precise float4 fxo_tmp_precise_s2 = (v0[1].xyxx / v0[1].wwww);
    uint4 fxo_tmp_ssa_s3 = asuint((fxo_tmp_precise_s2));
    precise float4 fxo_tmp_precise_s4 = (v0[0].xxxy / v0[0].wwww);
    uint4 fxo_tmp_ssa_s5 = asuint((fxo_tmp_precise_s4));
    precise float4 fxo_tmp_precise_s6 = ((-asfloat(uint4(asuint(fxo_tmp_ssa_s5).z, asuint(fxo_tmp_ssa_s5).w, asuint(fxo_tmp_ssa_s5).z, asuint(fxo_tmp_ssa_s5).z))) + asfloat(uint4(asuint(fxo_tmp_ssa_s3).x, asuint(fxo_tmp_ssa_s3).y, asuint(fxo_tmp_ssa_s3).x, asuint(fxo_tmp_ssa_s3).x)));
    uint4 fxo_tmp_ssa_s7 = asuint((fxo_tmp_precise_s6));
    uint4 fxo_tmp_expr_s8 = asuint(fxo_tmp_ssa_s7);
    uint4 fxo_tmp_expr_s9 = uint4(fxo_tmp_expr_s8.x, fxo_tmp_expr_s8.y, fxo_tmp_expr_s8.x, fxo_tmp_expr_s8.x);
    float4 fxo_tmp_expr_s10 = asfloat(fxo_tmp_expr_s9);
    float4 fxo_tmp_expr_s11 = dot(fxo_tmp_expr_s10.xy, fxo_tmp_expr_s10.xy).xxxx;
    uint4 fxo_tmp_ssa_s12 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s11).z, asuint(fxo_tmp_expr_s11).z, asuint(fxo_tmp_expr_s11).z, asuint(fxo_tmp_expr_s11).z)))));
    precise float4 fxo_tmp_precise_s13 = (asfloat(uint4(fxo_tmp_ssa_s12.z, fxo_tmp_ssa_s12.z, fxo_tmp_ssa_s12.z, fxo_tmp_ssa_s12.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s7).x, asuint(fxo_tmp_ssa_s7).y, asuint(fxo_tmp_ssa_s7).x, asuint(fxo_tmp_ssa_s7).x)));
    uint4 fxo_tmp_ssa_s14 = asuint((fxo_tmp_precise_s13));

    r0.zw = fxo_ssa_32_0.zw;
    r1.xy = asuint(fxo_tmp_ssa_s14).xy;
    r1.z = fxo_tmp_ssa_s12.z;
    r1.w = asuint(fxo_tmp_ssa_s5).w;
    r1.z = asuint(((-asfloat(r1.xxxx)))).z;

    precise float4 fxo_tmp_precise_s15 = (asfloat(r1.yzxy) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzw);
    precise float4 fxo_tmp_precise_s16 = (fxo_tmp_precise_s15 * float4(g_edgeCutoff, g_edgeThickness, 0.0f, 0.0f).yyyy);
    precise float4 fxo_tmp_precise_s17 = (fxo_tmp_precise_s16.xyxx * v0[0].wwww);
    uint4 fxo_tmp_ssa_s18 = asuint((fxo_tmp_precise_s17));
    uint4 fxo_ssa_115_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    precise float4 fxo_precise_123 = (asfloat(uint4(asuint(fxo_tmp_ssa_s18).x, asuint(fxo_tmp_ssa_s18).y, fxo_ssa_115_0.w, fxo_ssa_115_0.w)) + v0[0]);
    precise float4 fxo_tmp_precise_s20 = (fxo_tmp_precise_s16.zwzz * v0[0].wwww);
    uint4 fxo_tmp_ssa_s21 = asuint((fxo_tmp_precise_s20));
    precise float4 fxo_precise_139 = ((-asfloat(uint4(asuint(fxo_tmp_ssa_s21).x, asuint(fxo_tmp_ssa_s21).y, r0.z, r0.w))) + fxo_precise_123);

    r0.xy = asuint(fxo_tmp_ssa_s21).xy;
    r1.xyzw = asuint(fxo_tmp_precise_s16).xyzw;
    r2.xy = asuint(fxo_tmp_ssa_s18).xy;
    r2.zw = fxo_ssa_115_0.zw;
    r3.xyzw = asuint(fxo_precise_139).xyzw;
    r0.xy = asuint(((-asfloat(r0.xyxx)))).xy;
    o0.xyzw = (asfloat(r3)).xyzw;
    o1.x = (v1[0].xxxx).x;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.x;
    geometryStream.Append(stageVertex);

    uint4 fxo_tmp_ssa_s23 = asuint((v0[0].xyxx));
    uint4 fxo_ssa_171_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    precise float4 fxo_precise_179 = ((-asfloat(r2)) + asfloat(uint4(fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.y, fxo_ssa_171_0.z, fxo_ssa_171_0.w)));
    uint4 fxo_tmp_ssa_s25 = asuint((v0[0].zzzw));
    precise float4 fxo_precise_193 = (asfloat(uint4(r0.x, r0.y, fxo_tmp_ssa_s25.z, fxo_tmp_ssa_s25.w)) + fxo_precise_179);

    r0.xyzw = asuint(fxo_precise_193).xyzw;
    r2.xyzw = asuint(fxo_precise_179).xyzw;
    r3.xy = fxo_tmp_ssa_s23.xy;
    r3.zw = fxo_ssa_171_0.zw;
    o0.xyzw = (asfloat(r0)).xyzw;
    o1.x = (v1[0].xxxx).x;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.x;
    geometryStream.Append(stageVertex);

    precise float4 fxo_tmp_precise_s27 = mad(asfloat(r1.xyxx), v0[1].wwww, v0[1].xyxx);
    uint4 fxo_tmp_ssa_s28 = asuint((fxo_tmp_precise_s27));
    precise float4 fxo_tmp_precise_s29 = (asfloat(r1.zwzz) * v0[1].wwww);
    uint4 fxo_tmp_ssa_s30 = asuint((fxo_tmp_precise_s29));
    precise float4 fxo_tmp_precise_s31 = (asfloat(r1.xyxx) * v0[1].wwww);
    uint4 fxo_tmp_ssa_s32 = asuint((fxo_tmp_precise_s31));
    uint4 fxo_tmp_ssa_s33 = asuint((v0[1].zzzw));
    uint4 fxo_ssa_245_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    precise float4 fxo_precise_253 = (asfloat(uint4(asuint(fxo_tmp_ssa_s28).x, asuint(fxo_tmp_ssa_s28).y, fxo_tmp_ssa_s33.z, fxo_tmp_ssa_s33.w)) + asfloat(uint4(asuint(fxo_tmp_ssa_s30).x, asuint(fxo_tmp_ssa_s30).y, fxo_ssa_245_0.z, fxo_ssa_245_0.w)));

    r1.xy = asuint(fxo_tmp_ssa_s32).xy;
    r2.xyzw = asuint(fxo_precise_253).xyzw;
    r3.xy = asuint(fxo_tmp_ssa_s30).xy;
    r3.zw = fxo_ssa_245_0.zw;
    o0.xyzw = (asfloat(r2)).xyzw;
    o1.x = (v1[1].xxxx).x;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.x;
    geometryStream.Append(stageVertex);
    geometryStream.RestartStrip();
    o0.xyzw = (asfloat(r0)).xyzw;
    o1.x = (v1[0].xxxx).x;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.x;
    geometryStream.Append(stageVertex);
    o0.xyzw = (asfloat(r2)).xyzw;
    o1.x = (v1[1].xxxx).x;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.x;
    geometryStream.Append(stageVertex);

    uint4 fxo_ssa_297_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    precise float4 fxo_precise_305 = ((-asfloat(uint4(r1.x, r1.y, fxo_ssa_297_0.z, fxo_ssa_297_0.w))) + v0[1]);
    precise float4 fxo_precise_314 = (asfloat(r3) + fxo_precise_305);

    r0.xyzw = asuint(fxo_precise_314).xyzw;
    r1.zw = fxo_ssa_297_0.zw;
    o0.xyzw = (asfloat(r0)).xyzw;
    o1.x = (v1[1].xxxx).x;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.x;
    geometryStream.Append(stageVertex);
    geometryStream.RestartStrip();

    return;
}

VS_OUTPUT fxo_entry3(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    float4 transformed = mul(float4(input.position0.xyz, 1.0), g_transform);

    output.sv_position0 = transformed.w * g_viewProjMat[3] + mul(transformed.xyz, (float3x4)g_viewProjMat);
    output.texcoord0 = input.position0.y;

    return output;
}

technique instanced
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
            DepthAccess = (g_depthAccess) ? READ_WRITE : NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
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
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
        GeometryShader = compile gs_5_0 fxo_entry2();
    }
}

technique main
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
            DepthAccess = (g_depthAccess) ? READ_WRITE : NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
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
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry3();
        PixelShader = compile ps_4_0 fxo_entry1();
        GeometryShader = compile gs_5_0 fxo_entry2();
    }
}

