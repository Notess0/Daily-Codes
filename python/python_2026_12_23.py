import anthropic


def main():
    # Initialize the Anthropic client
    client = anthropic.Anthropic()
    
    # Create a message using Claude API
    message = client.messages.create(
        model="claude-3-5-sonnet-20241022",
        max_tokens=1024,
        messages=[
            {
                "role": "user",
                "content": "Write a short poem about Python programming in exactly 4 lines."
            }
        ]
    )
    
    # Extract and print the response
    poem = message.content[0].text
    print("Claude's Poem about Python:")
    print("-" * 40)
    print(poem)
    print("-" * 40)
    
    # Create another message with follow-up
    follow_up = client.messages.create(
        model="claude-3-5-sonnet-20241022",
        max_tokens=256,
        messages=[
            {
                "role": "user",
                "content": "What are three key benefits of using Python for scripting?"
            }
        ]
    )
    
    # Print the follow-up response
    benefits = follow_up.content[0].text
    print("\nThree Benefits of Python:")
    print("-" * 40)
    print(benefits)
    print("-" * 40)


if __name__ == "__main__":
    main()
