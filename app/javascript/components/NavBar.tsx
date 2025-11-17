import React from "react";
import Nav from "react-bootstrap/Nav";
import Navbar from "react-bootstrap/Navbar";
import { Link, useNavigate } from "react-router-dom";
import { User } from "./types";

interface Props {
  user: User | null;
  setUser: (user: User | null) => void;
}

function NavBar(props: Props) {
  const { user, setUser } = props;
  let navigate = useNavigate();
  function handleLogoutClick() {
    fetch("/logout", { method: "DELETE" }).then((r) => {
      if (r.ok) {
        setUser(null);
        navigate("/");
      }
    });
  }

  return (
    <div>
      <Navbar collapseOnSelect expand="md" className="Nav mb-3">
        <Nav.Link as={Link} to="/">
          <Navbar.Brand className="font-weight-bold text-muted">
            Rewarding
          </Navbar.Brand>
        </Nav.Link>

        <Navbar.Toggle />

        <Navbar.Collapse className="justify-content-end">
          <Nav activeKey={window.location.pathname}>
            {user ? (
              <>
                <Nav.Link as={Link} to="/history">
                  Past Rewards
                </Nav.Link>
                <Nav.Link onClick={handleLogoutClick}>Logout</Nav.Link>
              </>
            ) : (
              <>
                <Nav.Link as={Link} to="/signup">
                  Signup
                </Nav.Link>
                <Nav.Link as={Link} to="/login">
                  Login
                </Nav.Link>
              </>
            )}
          </Nav>
        </Navbar.Collapse>
      </Navbar>
    </div>
  );
}

export default NavBar;
