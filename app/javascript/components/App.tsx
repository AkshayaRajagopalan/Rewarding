import React, { useEffect, useState } from "react";
import NavBar from "./NavBar";
import HomePage from "./HomePage";
import SignUpPage from "./SignUpPage";
import LoginPage from "./LoginPage";
import NotFound from "./NotFound";
import { Route, Routes } from "react-router-dom";
import { ToastContainer } from "react-toastify";
import PastRewardsPage from "./PastRewardsPage";
import { User } from "./types";

function App() {
  const [user, setUser] = useState<User | null>(null);

  function fetchAndSetUser() {
    fetch("/me").then((r) => {
      if (r.ok) {
        r.json().then((user) => setUser(user));
      }
    });
  }

  // auto-login
  useEffect(() => {
    fetchAndSetUser();
  }, []);

  return (
    <div className="App" style={{ maxWidth: "100vw" }}>
      <NavBar user={user} setUser={setUser} />
      <Routes>
        <Route
          path="/"
          element={<HomePage user={user} refetch={fetchAndSetUser} />}
        />
        <Route path="/login" element={<LoginPage onLogin={setUser} />} />
        <Route path="/signup" element={<SignUpPage onLogin={setUser} />} />
        <Route path="/history" element={<PastRewardsPage user={user} />} />
        <Route path="*" element={<NotFound />} />
      </Routes>
      <ToastContainer />
    </div>
  );
}

export default App;
