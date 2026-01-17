/// Basic subtraction algorithm implementation
/// This module provides functions for performing subtraction operations

/// Subtracts two felt252 values
/// 
/// # Arguments
/// * `a` - The minuend (number to subtract from)
/// * `b` - The subtrahend (number to subtract)
/// 
/// # Returns
/// The result of a - b
fn subtract(a: felt252, b: felt252) -> felt252 {
    a - b
}

/// Subtracts two unsigned integers
/// 
/// # Arguments
/// * `a` - The minuend (number to subtract from)
/// * `b` - The subtrahend (number to subtract)
/// 
/// # Returns
/// The result of a - b
/// 
/// # Panics
/// This function will panic if b > a (underflow)
fn subtract_u256(a: u256, b: u256) -> u256 {
    assert(a >= b, 'Subtraction underflow: b cannot be greater than a');
    a - b
}

/// Subtracts multiple values from a starting value
/// 
/// # Arguments
/// * `start` - The starting value
/// * `values` - Array of values to subtract
/// 
/// # Returns
/// The result after subtracting all values from start
fn subtract_multiple(mut start: felt252, values: Span<felt252>) -> felt252 {
    let mut i: usize = 0;
    let len = values.len();
    loop {
        if i >= len {
            break;
        }
        start = start - *values.at(i);
        i += 1;
    };
    start
}

#[cfg(test)]
mod tests {
    use super::{subtract, subtract_u256, subtract_multiple};

    #[test]
    fn test_subtract_basic() {
        let result = subtract(10, 3);
        assert(result == 7, 'Expected 7');
    }

    #[test]
    fn test_subtract_zero() {
        let result = subtract(5, 0);
        assert(result == 5, 'Expected 5');
    }

    #[test]
    fn test_subtract_u256() {
        let a: u256 = 100;
        let b: u256 = 30;
        let result = subtract_u256(a, b);
        assert(result == 70, 'Expected 70');
    }

    #[test]
    fn test_subtract_multiple() {
        let start: felt252 = 100;
        let mut values = array![10, 20, 30];
        let result = subtract_multiple(start, values.span());
        assert(result == 40, 'Expected 40');
    }
}
