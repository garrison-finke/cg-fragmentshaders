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
    float x = 2.0 * model_uv.x - 1.0;
    float y = 2.0 * model_uv.y - 1.0;
    float theta = atan(y, x);
    float radius = pow(sqrt(x * x + y * y), 1.5);
    vec2 coordinate = radius * vec2(cos(theta), sin(theta));
    coordinate = 0.5 * (coordinate + 1.0);
    FragColor = texture(image, coordinate);
}
