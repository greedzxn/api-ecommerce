package br.com.greedzxn.commerce.user.dto;

import java.util.UUID;

/**
 * UserResponse
 */
public record UserResponse(
    UUID id,
    String name,
    String email) {
}
