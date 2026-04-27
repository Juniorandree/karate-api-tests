package examples.users;

import com.intuit.karate.junit5.Karate;

class UsersRunner {

    @Karate.Test
//    Karate testUsers() {
//        return Karate.run("users").relativeTo(getClass());

        Karate testUsers() {
            return Karate.run("ejercicio2.feature").tags("@unico1").relativeTo(getClass());

    }


}
