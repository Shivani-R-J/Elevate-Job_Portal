import org.mindrot.jbcrypt.BCrypt;

public class PasswordHash {
    public static void main(String[] args) {
        String hash = BCrypt.hashpw("Bob", BCrypt.gensalt());
        System.out.println(hash);
    }
}


