shader_type canvas_item;

// Uniforms for customization
uniform float intensity : hint_range(0.0, 5.0) = 1.0;
uniform float speed : hint_range(0.0, 5.0) = 1.0;
uniform vec4 flame_color : source_color = vec4(1.0, 0.3, 0.0, 1.0);
uniform vec4 core_color : source_color = vec4(1.0, 0.9, 0.1, 1.0);
uniform float noise_scale : hint_range(0.1, 10.0) = 2.0;

// Motion parameters (set from CharacterBody2D)
uniform vec2 motion_direction = vec2(0.0, -1.0);
uniform float motion_velocity : hint_range(0.0, 500.0) = 0.0;
uniform float max_velocity = 300.0;

// Noise texture
uniform sampler2D noise_texture;

void fragment() {
    // Base UV with time-based animation
    vec2 base_uv = UV;
    
    // Calculate velocity influence (normalized 0-1)
    float velocity_factor = clamp(motion_velocity / max_velocity, 0.0, 1.0);
    
    // Apply motion direction with velocity influence
    vec2 motion_influence = motion_direction * velocity_factor * 0.3;
    vec2 animated_uv = base_uv + (motion_influence + vec2(0.0, -1.0)) * TIME * speed;
    
    // Sample multiple noise layers
    float noise1 = texture(noise_texture, animated_uv * noise_scale).r;
    float noise2 = texture(noise_texture, (animated_uv + vec2(0.3, 0.7)) * noise_scale * 1.5).r;
    float noise3 = texture(noise_texture, (animated_uv + vec2(0.7, 0.3)) * noise_scale * 0.8).g;
    
    // Combine noise layers
    float combined_noise = (noise1 + noise2 + noise3) / 3.0;
    
    // Base fire gradient (always rises upward)
    float base_gradient = 1.0 - UV.y;
    
    // Apply horizontal stretching based on motion direction
    float horizontal_stretch = 1.0 - abs(motion_direction.x) * velocity_factor * 0.5;
    vec2 stretched_uv = vec2(UV.x * horizontal_stretch, UV.y);
    
    // Final fire pattern with motion influence
    float fire_pattern = base_gradient * combined_noise * intensity;
    
    // Add directional distortion
    vec2 distortion = motion_direction * velocity_factor * fire_pattern * 0.1;
    float distorted_pattern = texture(noise_texture, (stretched_uv + distortion) * noise_scale).r * base_gradient;
    
    // Combine patterns
    float final_fire = max(fire_pattern, distorted_pattern);
    
    // Color mixing
    vec4 final_color = mix(flame_color, core_color, final_fire * 2.0);
    
    // Alpha based on fire intensity
    final_color.a = final_fire;
    
    COLOR = final_color;
}