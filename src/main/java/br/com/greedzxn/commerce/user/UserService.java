package br.com.greedzxn.commerce.user;

import java.util.Optional;
import java.util.UUID;

import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import br.com.greedzxn.commerce.exception.EmailAlreadyExistsException;
import br.com.greedzxn.commerce.exception.UserNotFoundException;
import br.com.greedzxn.commerce.user.dto.UserRequest;
import br.com.greedzxn.commerce.user.dto.UserResponse;

/**
 * UserService
 */
@Service
public class UserService {

  private final UserRepository userRepository;
  private final PasswordEncoder passwordEncoder;

  public UserService(UserRepository userRepository, PasswordEncoder passwordEncoder) {
    this.userRepository = userRepository;
    this.passwordEncoder = passwordEncoder;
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

  public UserResponse createNewUser(UserRequest request) {
    String name = request.name();
    String email = request.email();
    if (emailExists(email)) {
      throw new EmailAlreadyExistsException("O email " + email + " já está vinculado a outra conta");
    }
    String passwordHash = passwordEncoder.encode(request.password());

    User savedUser = userRepository.save(new User(name, email, passwordHash));

    return new UserResponse(savedUser.getId(), savedUser.getName(), savedUser.getEmail());
  }
}
