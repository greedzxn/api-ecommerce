package br.com.greedzxn.commerce.user;

import java.util.UUID;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import br.com.greedzxn.commerce.exception.UserNotFoundException;
import br.com.greedzxn.commerce.user.dto.UserRequest;
import br.com.greedzxn.commerce.user.dto.UserResponse;
import jakarta.validation.Valid;

/**
 * UserController
 */

@RestController
@RequestMapping("/api/users")
public class UserController {

  private final UserService userService;

  public UserController(UserService userService) {
    this.userService = userService;
  }

  @GetMapping("/{id}")
  public UserResponse acessUserId(@PathVariable UUID id) {
    User user = userService.findUserById(id)
        .orElseThrow(() -> new UserNotFoundException("Usuário com id " + id + " não encontrado."));

    return new UserResponse(user.getId(), user.getName(), user.getEmail());
  }

  @PostMapping()
  public ResponseEntity<UserResponse> createUser(@Valid @RequestBody UserRequest request) {
    UserResponse user = userService.createNewUser(request);
    return ResponseEntity.status(HttpStatus.CREATED).body(user);
  }
}
