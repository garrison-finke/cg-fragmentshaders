#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;
uniform sampler2D watermark;

// Output
out vec4 FragColor;

void main() {
    // Color
    vec3 imageColor = texture(image, model_uv).rgb;
    vec3 watermarkColor = texture(watermark, model_uv).rgb;
    float L = 0.299 * watermarkColor.r + 0.587 * watermarkColor.g + 0.114 * watermarkColor.b;
    FragColor = vec4((0.5 + L / 2.0) * imageColor, 1.0);
}
