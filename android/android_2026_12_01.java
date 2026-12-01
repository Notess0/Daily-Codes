package com.example.myapp;

import android.content.Context;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.ImageView;

public class CustomCardView extends LinearLayout {
    private TextView titleTextView;
    private TextView descriptionTextView;
    private ImageView iconImageView;

    public CustomCardView(Context context) {
        super(context);
        init(context);
    }

    public CustomCardView(Context context, AttributeSet attrs) {
        super(context, attrs);
        init(context);
    }

    public CustomCardView(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        init(context);
    }

    private void init(Context context) {
        setOrientation(LinearLayout.VERTICAL);
        setLayoutParams(new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));
        setPadding(16, 16, 16, 16);

        iconImageView = new ImageView(context);
        iconImageView.setLayoutParams(new LayoutParams(100, 100));
        addView(iconImageView);

        titleTextView = new TextView(context);
        titleTextView.setTextSize(18);
        titleTextView.setPadding(0, 8, 0, 4);
        addView(titleTextView);

        descriptionTextView = new TextView(context);
        descriptionTextView.setTextSize(14);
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
