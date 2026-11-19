package br.com.greedzxn.commerce.user;

import java.util.Optional;
import java.util.UUID;

import org.springframework.stereotype.Service;

/**
 * UserService
 */
@Service
public class UserService {

  private final UserRepository userRepository;

  public UserService(UserRepository userRepository) {
    this.userRepository = userRepository;
  }

  public boolean emailExists(String email) {
    return userRepository.existsByEmail(email);
  }

  public Optional<User> findUserByEmail(String email) {
    return userRepository.findByEmail(email);
  }

  public Optional<User> findUserById(UUID id) {
    return userRepository.findById(id);
  }
}
