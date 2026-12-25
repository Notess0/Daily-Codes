package com.example.myapp;

import android.content.Context;
import android.util.AttributeSet;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.ImageView;

public class CustomCardView extends LinearLayout {
    private TextView titleTextView;
    private TextView descriptionTextView;
    private ImageView iconImageView;

    public CustomCardView(Context context) {
        super(context);
        init();
    }

    public CustomCardView(Context context, AttributeSet attrs) {
        super(context, attrs);
        init();
    }

    public CustomCardView(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        init();
    }

    private void init() {
        setOrientation(VERTICAL);
        setPadding(16, 16, 16, 16);

        iconImageView = new ImageView(getContext());
        iconImageView.setLayoutParams(new LayoutParams(64, 64));
        addView(iconImageView);

        titleTextView = new TextView(getContext());
        titleTextView.setTextSize(18);
        titleTextView.setPadding(0, 8, 0, 4);
        addView(titleTextView);

        descriptionTextView = new TextView(getContext());
        descriptionTextView.setTextSize(14);
        descriptionTextView.setAlpha(0.7f);
        addView(descriptionTextView);
    }

    public void setTitle(String title) {
        titleTextView.setText(title);
    }

    public void setDescription(String description) {
        descriptionTextView.setText(description);
    }

    public void setIcon(int drawableRes) {
        iconImageView.setImageResource(drawableRes);
    }
}
