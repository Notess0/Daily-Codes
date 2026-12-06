<?php

declare(strict_types=1);

class Calculator {
    public function __construct(
        private float $value = 0
    ) {}

    public function add(float $number): self {
        $this->value += $number;
        return $this;
    }

    public function subtract(float $number): self {
        $this->value -= $number;
        return $this;
    }

    public function multiply(float $number): self {
        $this->value *= $number;
        return $this;
    }

    public function divide(float $number): self {
        if ($number === 0) {
            throw new InvalidArgumentException("Division by zero");
        }
        $this->value /= $number;
        return $this;
    }

    public function result(): float {
        return $this->value;
    }

    public function reset(): self {
        $this->value = 0;
        return $this;
    }
}

$calc = new Calculator(10);

$result = $calc
    ->add(5)
    ->multiply(2)
    ->subtract(8)
    ->divide(2)
    ->result();

echo "Result: $result\n";
echo "Final value: " . $calc->result() . "\n";
