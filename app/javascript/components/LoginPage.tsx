import React, { useState } from "react";
import Form from "react-bootstrap/Form";
import Button from "react-bootstrap/Button";
import Alert from "react-bootstrap/Alert";
import "../index.css";
import { useNavigate } from "react-router-dom";
import { validateEmail } from "./utils";
import { User } from "./types";

interface Props {
  onLogin: (user: User) => void;
}

export default function LoginPage(props: Props) {
  let navigate = useNavigate();
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [errors, setErrors] = useState<String[]>([]);
  const [isLoading, setIsLoading] = useState(false);

  function validateForm() {
    return email.length > 0 && password.length > 0;
  }

  function handleSubmit(e: React.FormEvent) {
    e.preventDefault();
    setIsLoading(true);
    fetch("/login", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify({ email: email, password }),
    }).then((r) => {
      setIsLoading(false);
      if (r.ok) {
        r.json()
          .then((user) => props.onLogin(user))
          .then(() => navigate("/"));
      } else {
        r.json().then((err) => setErrors(err.errors));
      }
    });
  }

  function preSubmit(e: React.FormEvent) {
    if (!validateEmail(email)) {
      setErrors((prev) => {
        prev.push("Please enter a valid email");
        return prev;
      });
    } else {
      handleSubmit(e);
    }
  }

  return (
    <div className="Login">
      <Form onSubmit={preSubmit}>
        <Form.Group controlId="username">
          <Form.Label>Username</Form.Label>
          <Form.Control
            autoFocus
            autoComplete="off"
            type="email"
            value={email}
            onChange={(e) => setEmail(e.target.value)}
          />
        </Form.Group>
        <Form.Group style={{ marginTop: 20 }} controlId="password">
          <Form.Label>Password</Form.Label>
          <Form.Control
            type="password"
            value={password}
            onChange={(e) => setPassword(e.target.value)}
          />
        </Form.Group>
        <Button
          style={{ marginTop: 20 }}
          size="lg"
          type="submit"
          disabled={!validateForm()}
        >
          {isLoading ? "Loading..." : "Login"}
        </Button>
        <Form.Group>
          {errors.map((err) => (
            <Alert key={err as string}>{err}</Alert>
          ))}
        </Form.Group>
      </Form>
    </div>
  );
}
