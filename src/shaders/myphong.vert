#version 300 es

precision mediump float;

uniform mat4 modelMatrix;
uniform mat4 normalMatrix;
uniform mat4 viewMatrix;
uniform mat4 projectionMatrix;

// per-vertex data
in vec3 position;
in vec3 normal;
in vec4 color;
in vec2 texCoord;

// data we want to send to the rasterizer and eventually the fragment shader
out vec3 worldPosition;
out vec3 worldNormal;
out vec4 vertColor;
out vec2 uv;

void main()
{
    // position in homogenous coords is x, y, z, 1
    worldPosition = (modelMatrix * vec4(position, 1)).xyz;

    // vector in homogenous coords is x, y, z, 0
    worldNormal = normalize((normalMatrix * vec4(normal, 0)).xyz);

    // output the vertex color to the fragment shader
    vertColor = color;

    // output the texture coordinate to the fragment shader
    uv = texCoord;

    // compute the 2D screen coordinate position
    gl_Position = projectionMatrix * viewMatrix * modelMatrix * vec4(position, 1);
}