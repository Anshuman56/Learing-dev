when I add the profile into the App it give me the blank because I give null to the userContext.
Prop drilling is bad.
Context's 3 steps are createContext, Provide Value and useContext.
Outside the provider, useContext gives data from the UserContext.jsx so it show nothing in the screen.
In the IMS, the context holds data, so every page can access it.
