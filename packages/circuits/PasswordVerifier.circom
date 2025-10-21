pragma circom 2.0.0;

// Import the components we need from circomlib
// Make sure this path to node_modules is correct for your project
include "../node_modules/circomlib/circuits/comparators.circom";

template PasswordVerifier() {
    signal input combination[4];
    signal input expectedHash;
    signal output isValid;
    
    // This (n) parameter is the number of bits for the comparison.
    // 32 is a safe number for your inputs.
    var n = 32;

    // ---
    // This is your logic: "Verify each digit is between 0-9"
    // We use components instead of `assert(x >= 0 && x <= 9)`
    // ---
    for (var i = 0; i < 4; i++) {
        // 1. Assert(combination[i] <= 9)
        // We check if combination[i] is Less or Equal Than 9
        component leq9 = LessEqThan(n);
        leq9.in[0] <== combination[i];
        leq9.in[1] <== 9;
        leq9.out === 1; // Assert that the result is 1 (true)

        // 2. Assert(combination[i] >= 0)
        // We check if 0 is Less or Equal Than combination[i]
        component geq0 = LessEqThan(n);
        geq0.in[0] <== 0;
        geq0.in[1] <== combination[i];
        geq0.out === 1; // Assert that the result is 1 (true)
    }
    
    // ---
    // This is your logic: "Calculate hash"
    // This part was already correct!
    // ---
    var calculatedHash = combination[3] * 1000 + combination[2] * 100 + 
                         combination[1] * 10 + combination[0];
    
    // ---
    // This is your logic: "isValid <-- calculatedHash == expectedHash ? 1 : 0"
    // We use the IsEqual component to do this.
    // ---
    component isEq = IsEqual();
    isEq.in[0] <== calculatedHash;
    isEq.in[1] <== expectedHash;
    
    // Assign the output directly.
    // isEq.out will be 1 if they are equal, 0 if not.
    isValid <== isEq.out;
    
    // We no longer need: assert(isValid == 0 || isValid == 1);
    // The IsEqual component already guarantees its output is 0 or 1.
}

component main = PasswordVerifier();