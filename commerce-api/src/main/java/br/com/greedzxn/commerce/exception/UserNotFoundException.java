package br.com.greedzxn.commerce.exception;

/**
 * UserNotFoundException
 */
public class UserNotFoundException extends RuntimeException {

  public UserNotFoundException(String message) {
    super(message);
  }
}
