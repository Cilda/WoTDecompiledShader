// Decompiled by fxopack.

// --- loose global constants ($Globals) ---
float4 g_uvTransform;
float g_mip;
float g_element;
float4 g_colorMultiplier;
float4 g_backgroundUVScale;
float4 g_backgroundColor;
bool g_backgroundFill;
bool g_disableAlpha;
bool g_grayscaleMode;
bool g_isArray;

// --- selection variables ($Selection) ---
shared selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];

Texture2D g_backgroundMap;
Texture2D g_diffuseMap;
Texture2DArray g_diffuseMapArray;

SamplerState SS_TEXTURE_VIEWER_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler g_backgroundMapSmplSampler = sampler_state
{
    Texture = g_backgroundMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float2 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;

    output.sv_position0 = float4(input.position0, 0.0, 1.0);
    output.texcoord0 = (input.texcoord0 - 0.5) * g_uvTransform.zw + (g_uvTransform.xy + 0.5);
    output.texcoord1 = input.texcoord0 * g_backgroundUVScale.xy;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 backgroundMapXyzw;

    if (!g_backgroundFill)
    {
        backgroundMapXyzw = tex2D(g_backgroundMapSmplSampler, input.texcoord1);
    }
    else
    {
        backgroundMapXyzw = g_backgroundColor;
    }

    float4 diffuseMapArrayXyzw;

    if (g_isArray)
    {
        diffuseMapArrayXyzw = g_diffuseMapArray.SampleLevel(SS_TEXTURE_VIEWER_shared,
            float3(input.texcoord0, g_element), g_mip);
    }
    else
    {
        diffuseMapArrayXyzw = g_diffuseMap.SampleLevel(SS_TEXTURE_VIEWER_shared, input.texcoord0, g_mip);
    }

    bool2 condition = input.texcoord0 < 0.0;
    bool2 condition1 = 1.0 < input.texcoord0;
    bool condition2 = condition.y || condition1.x || condition.x;
    float4 product = diffuseMapArrayXyzw * g_colorMultiplier;
    float factor = saturate(g_grayscaleMode ? 1.0 : g_disableAlpha ? 1.0 : product.w);

    output.sv_target0 = condition1.y || condition2 ? backgroundMapXyzw
        : float4(lerp(backgroundMapXyzw.xyz,
        saturate(g_grayscaleMode ? dot(diffuseMapArrayXyzw, g_colorMultiplier) : product.xyz), factor),
        lerp(backgroundMapXyzw.w, factor, factor));

    return output;
}

technique TextureViewer
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

