package th.ac.cdti.rottenpotatoes.domain;

/** A person who goes to the movies, known by a name and an email. */
public record Moviegoer(String name, String email) {
  /** Checks that the name is not blank and that the email contains an at sign. */
  public Moviegoer {
    if (name == null || name.isBlank()) {
      throw new IllegalArgumentException("name must not be blank");
    }
    if (email == null || !email.contains("@")) {
      throw new IllegalArgumentException("email must contain @");
    }
  }
}
