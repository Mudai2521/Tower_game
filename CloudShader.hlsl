
SamplerState ColorSmp : register(s0);
 
Texture3D ColorMap : register(t0);


cbuffer Transform : register(b0)
{
    float4x4 World; // ワールド行列
    float4x4 View; // ビュー行列
    float4x4 Proj; // 投影行列
    float4 CameraPos; //カメラ座標
    float4 CloudCenterPos; //雲の中央座標
}

struct VSInput
{
    float4 position : POSITION;
    float3 uv : TEXCOORD; // UV
    float4 color : COLOR;
};

struct PSInput
{
    float4 position : SV_POSITION;
    float4 poscopy : POSITION;
    float3 uv : TEXCOORD;
};

PSInput VSMain(VSInput input)
{
    PSInput result;

    result.position = input.position;
    result.position = mul(Proj, mul(View, mul(World, result.position)));
    result.poscopy = mul(World, input.position);
    result.uv = input.uv;

    return result;
}

float4 PSMain(PSInput input) : SV_TARGET
{
    float4 result = float4(0.0f, 0.0f, 0.0f, 0.0f);
    
    float4 lightPos = float4(0.0f, -100.0f, 200.0f, 0.0f);
    
    const int maxSteps = 30;
    const float rayDist = 5.0f;
    const float cloudDepth = 150.0f;
    const float alphaPal_1 = 0.25f;
    const float alphaPal_2 = 3.7f;
    const float lightDist = 20.0f;
    const float texScale = 15.0f;
    
    //モアレ防止のためにzで割る
    float4 rayVec = normalize(input.poscopy - CameraPos) / normalize(input.poscopy - CameraPos).z;
    
    [unroll(maxSteps)]
    for (int cnt = 0; cnt < maxSteps; cnt++)
    {
        float4 ray = CameraPos + rayVec * cnt * rayDist;
        float depth = length(ray.xyz - CloudCenterPos.xyz);
        float concentration = clamp((cloudDepth - depth) > 0 ? (cloudDepth - depth) / cloudDepth : 0, 0.0f, 1.0f);
        float alpha = clamp((ColorMap.Sample(ColorSmp, ray.xyz / texScale).x * concentration - alphaPal_1) * alphaPal_2, 0.0f, 1.0f);
        
        if(alpha<0.0f)
        {
            cnt--;
            continue;
        }
        
        float4 lightSamplePos = float4((ray.xyz + normalize(lightPos.xyz - ray.xyz) * lightDist) , 0.0f);
        depth = length(lightSamplePos.xyz - CloudCenterPos.xyz);
        concentration = clamp((cloudDepth - depth) > 0 ? (cloudDepth - depth) / cloudDepth : 0, 0.0f, 1.0f);
        
        float3 cloudColor = lerp(float3(0.9176f, 0.9686f, 0.9803f), float3(0.0039f, 0.1882f, 0.2078f),
        clamp((ColorMap.Sample(ColorSmp, lightSamplePos.xyz / texScale).x * concentration - alphaPal_1) * alphaPal_2, 0.0f, 1.0f));
        
        //cloudColor = float3(0.9176f, 0.9686f, 0.9803f);
        
        alpha = (1.0f - result.a) * alpha;
        result += float4(cloudColor * alpha, alpha);
        if (result.a>1.0f)
        {
            break;
        }

    }
    
    result.xyz = clamp(result.xyz, float3(0.0039f, 0.1882f, 0.2078f), float3(0.9176f, 0.9686f, 0.9803f));
    
    
    return result;
}
