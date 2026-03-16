Shader "Unlit/HeadShader"
{
    Properties
    {
        _MainTex ("Texture", 2D) = "white" {}
        _Period ("Period", Range(0.0,100.0)) = 1.0
        _Dividor ("Dividor", Range(0.0,10.0)) = 4.0
        _Scale ("Scale", Range(0, 20)) = 3
        _Replication ("Replication", Range(0.0, 20.0)) = 2.0
    }
    SubShader
    {
        Tags { "RenderType"="Opaque" }
        LOD 100

        Pass
        {
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            // make fog work
            #pragma multi_compile_fog

            #include "UnityCG.cginc"

            struct appdata
            {
                float4 vertex : POSITION;
                float2 uv : TEXCOORD0;
            };

            struct v2f
            {
                float2 uv : TEXCOORD0;
                UNITY_FOG_COORDS(1)
                float4 vertex : SV_POSITION;
            };

            sampler2D _MainTex;
            float4 _MainTex_ST;
            float _Period;
            float _Dividor;
            int _Scale;
            float _Replication;

            v2f vert (appdata v)
            {
                v2f o;

                //Adding values from -1 to 1 from sin function
                //The period is the time it renders
                //The _Time animates inside time itself


                for(int i = 1; i < _Scale; i++)
                {
                    //v.vertex.z += i;                
                    //v.vertex.w += i;    
                    v.vertex.x += cos(_Time.y + pow(v.vertex.y, 2.0) * _Period / _Dividor);
                    v.vertex.z += cos(pow(v.vertex.y, 2.0) * _Period / _Dividor);
                    //v.vertex.x += cos(_Time.y + pow(v.vertex.y, 2.0) * _Period  / _Dividor);

                    //v.vertex.y += sin(_Time.y - pow(v.vertex.x, 2.0) * _Period / _Dividor);
                    //v.vertex.z += (_Scale)-i;
                    //v.vertex.w += (_Scale)-i;
                }

                v.uv.x += cos(_Time.y + pow(v.uv.x, 2.0) * _Period / _Dividor);
                v.uv.y += sin(_Time.y + pow(v.uv.x, 2.0) * _Period / _Dividor);

                o.vertex = UnityObjectToClipPos(v.vertex);
                o.uv = TRANSFORM_TEX(v.uv, _MainTex);
                UNITY_TRANSFER_FOG(o,o.vertex);
                return o;
            }

            fixed4 frag (v2f i) : SV_Target
            {
                // sample the texture
                fixed4 col = tex2D(_MainTex, i.uv);
                // apply fog
                UNITY_APPLY_FOG(i.fogCoord, col);
                return col;
            }
            ENDCG
        }
    }
}
