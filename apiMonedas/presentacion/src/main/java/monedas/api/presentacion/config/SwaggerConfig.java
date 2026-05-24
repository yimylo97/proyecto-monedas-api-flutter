package monedas.api.presentacion.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import io.swagger.v3.oas.models.Components;
import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.Info;
import io.swagger.v3.oas.models.security.SecurityRequirement;
import io.swagger.v3.oas.models.security.SecurityScheme;

@Configuration
public class SwaggerConfig {

        @Bean
        public OpenAPI configurarOpenAPI() {
                return new OpenAPI()
                                .info(new Info()
                                                .title("API Cambios de Moneda")
                                                .description("API para gestionar información de las monedas del mundo y sus cambios a lo largo del tiempo")
                                                .version("1.0.0"))
                                .addSecurityItem(new SecurityRequirement().addList("Bearer"))
                                .components(new Components()
                                                .addSecuritySchemes("Bearer", new SecurityScheme()
                                                                .type(SecurityScheme.Type.HTTP)
                                                                .scheme("bearer")
                                                                .bearerFormat("JWT")
                                                                .description("Ingresa el token JWT")));

        }
}