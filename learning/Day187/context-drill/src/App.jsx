import { useState } from "react";

import { UserContext } from "./UserContext";
import Page from "./page";

export default function App() {
  const [user, setUser] = useState("Anshuman");

  return (
    <>
      <h1>hello</h1>
      <UserContext.Provider value={{ user, setUser }}>
        <Page />
      </UserContext.Provider>
    </>
  );
}
