package com.example.myapp;

import android.content.Context;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.Toast;

public class LoginView extends LinearLayout {
    private EditText emailInput;
    private EditText passwordInput;
    private Button loginButton;

    public LoginView(Context context) {
        super(context);
        init(context);
    }

    public LoginView(Context context, AttributeSet attrs) {
        super(context, attrs);
        init(context);
    }

    public LoginView(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        init(context);
    }

    private void init(Context context) {
        setOrientation(VERTICAL);
        setPadding(32, 32, 32, 32);

        emailInput = new EditText(context);
        emailInput.setHint("Enter email");
        addView(emailInput);

        passwordInput = new EditText(context);
        passwordInput.setHint("Enter password");
        passwordInput.setInputType(android.text.InputType.TYPE_TEXT_VARIATION_PASSWORD);
        addView(passwordInput);

        loginButton = new Button(context);
        loginButton.setText("Login");
        loginButton.setOnClickListener(v -> handleLogin());
        addView(loginButton);
    }

    private void handleLogin() {
        String email = emailInput.getText().toString();
        String password = passwordInput.getText().toString();

        if (email.isEmpty() || password.isEmpty()) {
            Toast.makeText(getContext(), "Please fill all fields", Toast.LENGTH_SHORT).show();
            return;
        }

        Toast.makeText(getContext(), "Login successful", Toast.LENGTH_SHORT).show();
    }
}
