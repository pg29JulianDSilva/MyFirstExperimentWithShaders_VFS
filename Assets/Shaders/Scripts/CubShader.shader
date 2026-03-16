Shader "Unlit/CubShader"
{
    Properties
    {
        //Things like the name, or otdher types of data inside it
        _MainTex ("Texture", 2D) = "white" {}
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
                //structure
                float4 vertex : POSITION;

                //localposition
                float2 uv : TEXCOORD0;
            };

            struct v2f
            {
                //uv for the screen / clip space
                float2 uv : TEXCOORD0;
                //the new pass stuff
                UNITY_FOG_COORDS(1)
                //renderingtaget in relation to the clip / screen space
                float4 vertex : SV_POSITION;
            };

            //links it to the name of the shader
            sampler2D _MainTex;

            //
            float4 _MainTex_ST;

            v2f vert (appdata v)
            {
                //the local space
                v2f o;
                //This one transform it into final space for vertex
                o.vertex = UnityObjectToClipPos(v.vertex); //unity defautl functions

                //For example, this one is moving the mesh 5 units
                o.vertex += 5;

                //This one transform it into final space for uv
                o.uv = TRANSFORM_TEX(v.uv, _MainTex); //unity default functions
                UNITY_TRANSFER_FOG(o,o.vertex);
                return o;
            }

            fixed4 frag (v2f i) : SV_Target
            {
                // sample the texture, which what it does is that it goes for each fragment and it assign the main shader inside it
                fixed4 col = tex2D(_MainTex, i.uv);
                // apply fog
                UNITY_APPLY_FOG(i.fogCoord, col);
                return col;
            }
            ENDCG
        }
    }
}
