#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    // Color
    vec3 color = texture(image, model_uv).rgb;
    color = round(4.0 * color) / 4.0;
    FragColor = vec4(color, 1.0);
}
