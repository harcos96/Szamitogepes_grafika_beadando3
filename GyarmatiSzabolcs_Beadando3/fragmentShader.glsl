#version 430

in vec3 myColor;
in vec3 Normal;
in vec3 FragPos;
in vec2 TexCoord;

uniform vec3 lightPos;
uniform vec3 lightColor;
uniform bool lightingEnabled;
uniform bool isLightSource;
uniform sampler2D texture1;

out vec4 color;

void main(void)
{
    if (isLightSource) {
        // Draw the light source with its color and texture, no lighting
        vec4 texColor = texture(texture1, TexCoord);
        color = vec4(myColor, 1.0) * texColor;
    } else {
        if (lightingEnabled) {
            // Ambient
            float ambientStrength = 0.2;
            vec3 ambient = ambientStrength * lightColor;
            
            // Diffuse 
            vec3 norm = normalize(Normal);
            vec3 lightDir = normalize(lightPos - FragPos);
            float diff = max(dot(norm, lightDir), 0.0);
            vec3 diffuse = diff * lightColor;
            
            vec3 result = (ambient + diffuse) * myColor;
            color = vec4(result, 1.0);
        } else {
            color = vec4(myColor, 1.0);
        }
    }
}