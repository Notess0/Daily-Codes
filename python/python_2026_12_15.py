#!/usr/bin/env python3
import anthropic
import json

def main():
    client = anthropic.Anthropic()
    
    # Create initial message to Claude
    messages = [
        {
            "role": "user",
            "content": "I need help planning a Python project. What are the key steps I should follow?"
        }
    ]
    
    # First turn - get initial advice
    response = client.messages.create(
        model="claude-3-5-sonnet-20241022",
        max_tokens=1024,
        messages=messages
    )
    
    assistant_message = response.content[0].text
    print("Assistant's initial advice:")
    print(assistant_message)
    print("\n" + "="*50 + "\n")
    
    # Add assistant response to messages
    messages.append({
        "role": "assistant",
        "content": assistant_message
    })
    
    # Follow up message
    messages.append({
        "role": "user",
        "content": "Can you provide a simple code example for step 1?"
    })
    
    # Second turn - get code example
    response = client.messages.create(
        model="claude-3-5-sonnet-20241022",
        max_tokens=1024,
        messages=messages
    )
    
    code_example = response.content[0].text
    print("Code example for step 1:")
    print(code_example)
    print("\n" + "="*50 + "\n")
    
    # Add to messages and ask for feedback
    messages.append({
        "role": "assistant",
        "content": code_example
    })
    
    messages.append({
        "role": "user",
        "content": "How would you improve this code for production use?"
    })
    
    # Third turn - get improvement suggestions
    response = client.messages.create(
        model="claude-3-5-sonnet-20241022",
        max_tokens=1024,
        messages=messages
    )
    
    improvements = response.content[0].text
    print("Production improvements:")
    print(improvements)
    print("\n" + "="*50 + "\n")
    
    # Create a summary
    messages.append({
        "role": "assistant",
        "content": improvements
    })
    
    messages.append({
        "role": "user",
        "content": "Create a JSON summary of the best practices we discussed."
    })
    
    # Fourth turn - get JSON summary
    response = client.messages.create(
        model="claude-3-5-sonnet-20241022",
        max_tokens=1024,
        messages=messages
    )
    
    summary_text = response.content[0].text
    print("Best practices summary:")
    print(summary_text)
    
    # Try to extract JSON from the response
    try:
        # Find JSON block in response
        start = summary_text.find('{')
        end = summary_text.rfind('}') + 1
        if start != -1 and end > start:
            json_str = summary_text[start:end]
            practices = json.loads(json_str)
            print("\nParsed JSON:")
            print(json.dumps(practices, indent=2))
    except (json.JSONDecodeError, ValueError):
        print("\n(Could not parse JSON from response)")

if __name__ == "__main__":
    main()
