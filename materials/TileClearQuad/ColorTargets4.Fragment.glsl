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

precision mediump float;
precision highp int;
uniform highp vec4 ClearColor;
layout(location = 0) out highp vec4 bgfx_FragData0;
layout(location = 1) out highp vec4 bgfx_FragData1;
layout(location = 2) out highp vec4 bgfx_FragData2;
layout(location = 3) out highp vec4 bgfx_FragData3;
void main() {
    bgfx_FragData0 = ClearColor;
    bgfx_FragData1 = ClearColor;
    bgfx_FragData2 = ClearColor;
    bgfx_FragData3 = ClearColor;
}
