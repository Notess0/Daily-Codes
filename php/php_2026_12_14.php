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
            throw new InvalidArgumentException('Division by zero');
        }
        return $a / $b;
    }
}

$calculator = new Calculator();

try {
    echo "Addition: 10 + 5 = " . $calculator->add(10, 5) . "\n";
    echo "Subtraction: 10 - 5 = " . $calculator->subtract(10, 5) . "\n";
    echo "Multiplication: 10 * 5 = " . $calculator->multiply(10, 5) . "\n";
    echo "Division: 10 / 5 = " . $calculator->divide(10, 5) . "\n";
    echo "Division: 10 / 0 = " . $calculator->divide(10, 0) . "\n";
} catch (InvalidArgumentException $e) {
    echo "Error: " . $e->getMessage() . "\n";
}
