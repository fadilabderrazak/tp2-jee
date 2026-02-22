package com.tp2.beans;

import java.io.Serializable;

public class ContactBean implements Serializable {

	private static final long serialVersionUID = 1L;
	private String name;
    private String email;
    private String message;

    public ContactBean() {}

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }
}