#version 310 es

/*
* Available Macros:
*
* Passes:
* - DEBUG_BLIT_PASS (not used)
*
* Available Resources:
*
* Buffers:
* - uniform lowp usampler2D s_RasterColor;
*
* Uniforms:
* - uniform vec4 ClipPlanes;
* - uniform vec4 DebugMode;
*/

precision mediump float;
precision highp int;
float var_9718b;
uniform highp usampler2D s_RasterColor;
uniform highp vec4 DebugMode;
in highp vec2 v_texcoord0;
layout(location = 0) out highp vec4 bgfx_FragData0;
void main() {
    uvec4 var_b7b3d = texelFetch(s_RasterColor, ivec2(vec2(textureSize(s_RasterColor, 0)) * v_texcoord0), 0);
    uvec4 var_92586 = var_b7b3d;
    highp vec3 var_8322a;
    switch (uint(DebugMode.x))
    {
        case 14u:
        {
            uvec4 var_c1be4 = var_b7b3d;
            var_8322a = vec3(0.0, float(var_c1be4.w & 255u) * 0.0039215688593685626983642578125, 0.0);
            break;
        }
        case 18u:
        {
            uvec2 var_4477a = var_b7b3d.yz;
            highp vec4 var_01b5f = vec4(uvec4((var_4477a.x & 65535u) >> 8u, var_4477a.x & 255u, (var_4477a.y & 65535u) >> 8u, var_4477a.y & 255u)) * vec4(0.0039215688593685626983642578125);
            highp vec4 var_ea8ab = var_01b5f;
            var_8322a = ((var_01b5f.xyz * var_ea8ab.w) * 6.0) * vec3(0.16666667163372039794921875);
            break;
        }
        case 19u:
        {
            uvec2 var_da478 = uvec2((var_92586.x & 65535u) >> 8u, var_92586.x & 255u);
            var_8322a = (vec2(float(var_da478.x), var_9718b) * vec2(0.0039215688593685626983642578125)).xxx;
            break;
        }
        case 20u:
        {
            uvec2 var_d5c2b = uvec2((var_92586.x & 65535u) >> 8u, var_92586.x & 255u);
            var_8322a = (vec2(var_9718b, float(var_d5c2b.y)) * vec2(0.0039215688593685626983642578125)).yyy;
            break;
        }
        default:
        {
            var_8322a = vec3(0.0);
            break;
        }
    }
    bgfx_FragData0 = vec4(var_8322a, 1.0);
}
