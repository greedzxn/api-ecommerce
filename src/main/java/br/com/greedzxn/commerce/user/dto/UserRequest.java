package br.com.greedzxn.commerce.user.dto;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

/**
 * UserRequest
 */
public record UserRequest(
    @NotBlank(message = "O nome não estar vazio") String name,
    @NotBlank(message = "O email não pode ser vazio") @Email String email,
    @NotBlank @Size(min = 8, message = "A senha deve conter pelo menos 8 caracteres.") String password) {
}
