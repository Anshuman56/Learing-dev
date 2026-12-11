import { useContext } from "react";
import { UserContext } from "./UserContext";

export default function Profile() {
  const { user, setUser } = useContext(UserContext);
  return (
    <>
      <button onClick={() => setUser(null)}>LogOut</button>
      <button onClick={() => setUser("Anshuman")}>LogIN</button>
      {user === null ? <h1>Not logged in.</h1> : <h1>Logged in as {user}</h1>}
    </>
  );
}
