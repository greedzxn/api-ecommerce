package br.com.greedzxn.commerce.user;

import java.util.Optional;
import java.util.UUID;

import org.springframework.stereotype.Service;

import br.com.greedzxn.commerce.exception.UserNotFoundException;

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

  public User findUserByEmail(String email) {
    return userRepository.findByEmail(email)
        .orElseThrow(() -> new UserNotFoundException("Usuário não encontrado com no email: " + email));
  }

  public Optional<User> findUserById(UUID id) {
    return userRepository.findById(id);
  }
}
