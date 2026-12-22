<?php

declare(strict_types=1);

class Calculator
{
    public function add(float $a, float $b): float
    {
        return $a + $b;
    }

    public function subtract(float $a, float $b): float
    {
        return $a - $b;
    }

    public function multiply(float $a, float $b): float
    {
        return $a * $b;
    }

    public function divide(float $a, float $b): float
    {
        if ($b === 0.0) {
            throw new InvalidArgumentException("Division by zero is not allowed");
        }
        return $a / $b;
    }
}

$calc = new Calculator();

try {
    echo "Addition: " . $calc->add(10, 5) . "\n";
    echo "Subtraction: " . $calc->subtract(10, 5) . "\n";
    echo "Multiplication: " . $calc->multiply(10, 5) . "\n";
    echo "Division: " . $calc->divide(10, 5) . "\n";
    echo "Division by zero: " . $calc->divide(10, 0) . "\n";
} catch (InvalidArgumentException $e) {
    echo "Error: " . $e->getMessage() . "\n";
}
