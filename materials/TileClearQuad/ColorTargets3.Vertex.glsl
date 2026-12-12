#version 310 es

/*
* Available Macros:
*
* Passes:
* - COLOR_TARGETS0_PASS (not used)
* - COLOR_TARGETS1_PASS (not used)
* - COLOR_TARGETS2_PASS (not used)
* - COLOR_TARGETS3_PASS (not used)
* - COLOR_TARGETS4_PASS (not used)
*
* Available Resources:
*
* Uniforms:
* - uniform vec4 ClearColor;
* - uniform vec4 ClearDepth;
*/

uniform vec4 ClearDepth;
in vec4 a_position;
void main() {
    vec4 var_d4ec0 = a_position;
    vec2 var_db333 = (a_position.xy * 2.0) - vec2(1.0);
    var_d4ec0.x = var_db333.x;
    var_d4ec0.y = var_db333.y;
    vec4 var_bd4bf = var_d4ec0;
    var_bd4bf.z = (ClearDepth.x * 2.0) - 1.0;
    gl_Position = var_bd4bf;
}
