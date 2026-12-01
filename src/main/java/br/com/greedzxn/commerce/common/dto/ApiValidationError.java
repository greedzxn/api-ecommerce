package br.com.greedzxn.commerce.common.dto;

import java.util.Map;

public record ApiValidationError(
    String message,
    Map<String, String> errors) {
}
