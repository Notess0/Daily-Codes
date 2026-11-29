#!/usr/bin/env python3
import anthropic
import json

def calculate_fibonacci(n: int) -> list[int]:
    """Calculate fibonacci sequence up to n terms"""
    if n <= 0:
        return []
    elif n == 1:
        return [0]
    elif n == 2:
        return [0, 1]
    
    fib = [0, 1]
    for i in range(2, n):
        fib.append(fib[i-1] + fib[i-2])
    return fib

def analyze_sequence_with_claude(sequence: list[int]) -> str:
    """Use Claude to analyze the fibonacci sequence"""
    client = anthropic.Anthropic()
    
    prompt = f"""I have generated a Fibonacci sequence: {sequence}
    
Please provide a brief analysis of this sequence including:
1. The length of the sequence
2. The largest number in the sequence
3. Any interesting mathematical properties

Keep your response concise and factual."""
    
    message = client.messages.create(
        model="claude-3-5-sonnet-20241022",
        max_tokens=1024,
        messages=[
            {"role": "user", "content": prompt}
        ]
    )
    
    return message.content[0].text

def main():
    """Main function to demonstrate fibonacci and Claude analysis"""
    print("Fibonacci Sequence Generator with Claude Analysis")
    print("=" * 50)
    
    n_terms = 10
    print(f"\nGenerating Fibonacci sequence with {n_terms} terms...")
    
    sequence = calculate_fibonacci(n_terms)
    print(f"Generated sequence: {sequence}")
    
    print("\nAnalyzing sequence with Claude...")
    analysis = analyze_sequence_with_claude(sequence)
    print("\nClaude's Analysis:")
    print("-" * 50)
    print(analysis)
    print("-" * 50)
    
    result = {
        "sequence": sequence,
        "length": len(sequence),
        "analysis": analysis
    }
    
    print("\nFinal Result (JSON):")
    print(json.dumps(result, indent=2))

if __name__ == "__main__":
    main()
