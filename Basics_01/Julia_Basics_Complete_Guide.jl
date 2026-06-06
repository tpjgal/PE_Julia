"""
========================================================================
JULIA BASICS: COMPREHENSIVE GUIDE WITH BEST PRACTICES
========================================================================
Topics Covered:
1. Print in Different Ways
2. Get Input from Users
3. All Data Types
4. Constants
5. Variables (Declaration, Initialization)
6. Characters and Strings
7. Type Conversion/Casting
8. Operators
9. Conditional Statements
10. Control Statements (Loops)
11. Comments (Single and Multiple)
12. Best Practices and Naming Conventions
========================================================================
"""

# =========================================================================
# 1. COMMENTS - BEST PRACTICES
# =========================================================================

# Single-line comment using hash (#)
# Comments should explain WHY, not WHAT
# Best practice: Use clear, descriptive comments

#= 
This is a multi-line comment block in Julia.
It can span multiple lines and is useful for:
- Explaining complex logic
- Documenting sections
- Providing detailed context

Julia also supports docstrings:
- Use triple quotes for documentation
- Place them before functions or types
- They appear in help documentation
=#

# =========================================================================
# 2. NAMING CONVENTIONS & BEST PRACTICES
# =========================================================================

# ✓ GOOD: Clear, descriptive names following Julia conventions
student_name = "Alice"                  # snake_case for variables and functions
StudentData = Dict()                    # CamelCase for types/modules/constants
MAX_ATTEMPTS = 100                      # UPPER_CASE for constants
calculate_average(values) = sum(values) / length(values)  # snake_case for functions

# ✗ AVOID: Poor naming
x = 5                   # Too vague
sName = "Bob"           # camelCase (Julia prefers snake_case)
VARIABLE = 42           # Constants should be uppercase


# =========================================================================
# 3. PRINT IN DIFFERENT WAYS
# =========================================================================

println("=== PRINTING EXAMPLES ===")

# 1. println() - Print with newline
println("Method 1: Using println()")
println("This prints with automatic newline")

# 2. print() - Print without newline
print("Method 2: Using print() ")
print("(no newline)")
println()  # Add newline manually

# 3. String interpolation with $ (RECOMMENDED)
student_age = 20
subject = "Mathematics"
println("Method 3: String interpolation - $student_age years old studying $subject")

# 4. String interpolation with expressions
total_marks = 95
percentage = 85.5
println("Method 4: Marks = $total_marks, Percentage = $(percentage)%")

# 5. Printf-style formatting (using @printf macro)
using Printf
@printf("Method 5: Printf-style - Score: %.2f\n", percentage)

# 6. display() - Display with object representation
display_value = [1, 2, 3, 4, 5]
display(display_value)
println()

# 7. show() - Show object in compact form
show(display_value)
println()

# 8. string() function - Convert to string
full_message = string("The answer is ", 42, " and ", student_name)
println("Method 8: string() function - $full_message")


# =========================================================================
# 4. GET INPUT FROM USERS
# =========================================================================

println("\n=== USER INPUT EXAMPLES ===")

# Method 1: readline() - Get string input
println("Enter your name (or press Enter to skip):")
try
    user_name = readline()
    if user_name != ""
        println("Hello, $user_name!")
    else
        println("No name entered.")
    end
catch
    user_name = "User"
    println("Using default name: $user_name")
end

# Method 2: Parse input to specific type
println("\nEnter a number:")
try
    number_str = readline()
    user_number = parse(Float64, number_str)
    println("You entered: $user_number (type: $(typeof(user_number)))")
catch
    println("Invalid number entered")
end

# Method 3: Handling multiple inputs
println("\nEnter two numbers separated by space:")
try
    input_line = readline()
    numbers = parse.(Float64, split(input_line))
    if length(numbers) == 2
        println("Sum: $(numbers[1] + numbers[2])")
    end
catch
    println("Error parsing input")
end


# =========================================================================
# 5. ALL DATA TYPES IN JULIA
# =========================================================================

println("\n=== ALL DATA TYPES IN JULIA ===")

# 5.1 Numeric Types
println("\n--- NUMERIC TYPES ---")

# Integers (exact values, no decimal)
int_8bit = Int8(127)              # 8-bit integer: -128 to 127
int_16bit = Int16(32000)          # 16-bit integer
int_32bit = Int32(2000000000)     # 32-bit integer
int_64bit = Int64(9223372036854775807)  # 64-bit integer (default on 64-bit systems)
unsigned_int = UInt32(100)        # Unsigned integer
regular_int = 42                  # Default: Int64 on 64-bit systems

println("Int8: $int_8bit, type: $(typeof(int_8bit))")
println("Int16: $int_16bit, type: $(typeof(int_16bit))")
println("Int32: $int_32bit, type: $(typeof(int_32bit))")
println("Int64: $int_64bit, type: $(typeof(int_64bit))")
println("UInt32: $unsigned_int, type: $(typeof(unsigned_int))")
println("Regular Int: $regular_int, type: $(typeof(regular_int))")

# Floating-point numbers (decimal values)
float_32bit = Float32(3.14)       # Single precision
float_64bit = 3.14159265359       # Double precision (default)
scientific_notation = 1.5e10      # Scientific notation
negative_float = -2.5

println("\nFloat32: $float_32bit, type: $(typeof(float_32bit))")
println("Float64: $float_64bit, type: $(typeof(float_64bit))")
println("Scientific: $scientific_notation, type: $(typeof(scientific_notation))")

# Complex numbers
complex_num = 3 + 4im             # Real + Imaginary
complex_num2 = complex(5, 6)      # Using complex() function

println("\nComplex: $complex_num, type: $(typeof(complex_num))")
println("Complex: $complex_num2, type: $(typeof(complex_num2))")

# Rational numbers (exact fractions)
rational_num = 1//3               # Rational: 1/3
rational_num2 = Rational(22, 7)   # Rational approximation of π

println("\nRational: $rational_num, type: $(typeof(rational_num))")
println("Rational: $rational_num2, type: $(typeof(rational_num2))")

# 5.2 Boolean Type
println("\n--- BOOLEAN TYPE ---")
is_student = true                 # Boolean: true or false
is_working = false
logic_result = (10 > 5)           # Result of comparison

println("is_student: $is_student, type: $(typeof(is_student))")
println("is_working: $is_working, type: $(typeof(is_working))")
println("logic_result: $logic_result, type: $(typeof(logic_result))")

# 5.3 Character Type
println("\n--- CHARACTER TYPE ---")
char_a = 'A'                      # Single character
char_digit = '5'
char_special = '@'
char_space = ' '

println("Character 'A': $char_a, type: $(typeof(char_a))")
println("Character '5': $char_digit, type: $(typeof(char_digit))")
println("Character '@': $char_special, type: $(typeof(char_special))")
println("Unicode character 'π': $(Char(960)), type: $(typeof(Char(960)))")

# 5.4 String Type
println("\n--- STRING TYPE ---")
simple_string = "Hello, Julia!"
string_with_escape = "Line 1\nLine 2\tTabbed"
multiline_string = """
This is a multiline string
It can span multiple lines
Indentation is preserved
"""
empty_string = ""

println("Simple: $simple_string")
println("With escape: $string_with_escape")
println("Multiline: $multiline_string")
println("String type: $(typeof(simple_string))")

# 5.5 Array Type
println("\n--- ARRAY TYPE ---")
array_1d = [1, 2, 3, 4, 5]                   # 1D array (Vector)
array_2d = [1 2 3; 4 5 6; 7 8 9]            # 2D array (Matrix)
mixed_array = [1, "two", 3.0, true]         # Mixed types
empty_array = []

println("1D Array: $array_1d, type: $(typeof(array_1d))")
println("2D Array:\n$array_2d")
println("Mixed array: $mixed_array, type: $(typeof(mixed_array))")

# 5.6 Tuple Type (immutable)
println("\n--- TUPLE TYPE ---")
tuple_example = (10, 20, 30)                 # Immutable sequence
tuple_named = (name="Alice", age=25)         # Named tuple
single_element_tuple = (42,)                 # Note the comma!

println("Tuple: $tuple_example, type: $(typeof(tuple_example))")
println("Named tuple: $tuple_named")
println("Accessing named tuple: name=$(tuple_named.name), age=$(tuple_named.age)")

# 5.7 Dictionary Type
println("\n--- DICTIONARY TYPE ---")
dict_basic = Dict("name" => "Bob", "age" => 30, "city" => "NYC")
dict_numbers = Dict(1 => "one", 2 => "two", 3 => "three")
empty_dict = Dict()

println("Dictionary: $dict_basic")
println("Access: name=$(dict_basic["name"]), age=$(dict_basic["age"])")

# 5.8 Set Type (unique elements)
println("\n--- SET TYPE ---")
set_example = Set([1, 2, 3, 2, 1])          # Duplicates removed
empty_set = Set()

println("Set: $set_example, type: $(typeof(set_example))")

# 5.9 Nothing and Missing
println("\n--- NOTHING AND MISSING ---")
nothing_value = nothing                      # No value/return
missing_value = missing                      # Missing data indicator

println("Nothing: $nothing_value, type: $(typeof(nothing_value))")
println("Missing: $missing_value, type: $(typeof(missing_value))")

# 5.10 Range Type
println("\n--- RANGE TYPE ---")
range_1 = 1:5                                # Range from 1 to 5
range_2 = 1:2:10                             # Start:step:stop
range_float = 0.0:0.5:2.0                    # Float range

println("Range 1:5 = $range_1")
println("Range 1:2:10 = $range_2")
println("Float range: $(collect(range_float))")  # collect() converts to array


# =========================================================================
# 6. CONSTANTS
# =========================================================================

println("\n=== CONSTANTS ===")

# Constants are values that don't change during program execution
# Convention: Use UPPER_CASE for constant names

const GRAVITY = 9.81                         # Gravitational constant
const PI_VALUE = 3.14159265359              # Value of Pi
const MAX_STUDENTS = 100                     # Maximum students
const SCHOOL_NAME = "Central High School"   # School name

println("GRAVITY: $GRAVITY m/s²")
println("PI_VALUE: $PI_VALUE")
println("MAX_STUDENTS: $MAX_STUDENTS")
println("SCHOOL_NAME: $SCHOOL_NAME")

# ✓ BEST PRACTICE: Using const improves performance in functions
const TOTAL_MARKS = 500

# ✗ WRONG: Reassigning constants (will give warning/error)
# const GRAVITY = 10.0  # This would cause an error!


# =========================================================================
# 7. VARIABLES - DECLARATION AND INITIALIZATION
# =========================================================================

println("\n=== VARIABLES - DECLARATION AND INITIALIZATION ===")

# 7.1 Simple variable declaration and initialization
age = 25                                     # Integer
height = 5.9                                 # Float
name = "John"                                # String
is_active = true                             # Boolean

println("age = $age (type: $(typeof(age)))")
println("height = $height (type: $(typeof(height)))")
println("name = $name (type: $(typeof(name)))")
println("is_active = $is_active (type: $(typeof(is_active)))")

# 7.2 Multiple assignments (parallel assignment)
a, b, c = 10, 20, 30
println("\nMultiple assignment: a=$a, b=$b, c=$c")

# 7.3 Unpacking arrays/tuples
values = [100, 200, 300]
x, y, z = values
println("Unpacking: x=$x, y=$y, z=$z")

# 7.4 Swapping variables
p, q = 5, 10
p, q = q, p  # Swap
println("\nAfter swap: p=$p, q=$q")

# 7.5 Variable scope
function demonstrate_scope()
    local_var = "Local"     # Local to this function
    println("Inside function: $local_var")
end

global_var = "Global"
println("global_var: $global_var")
demonstrate_scope()


# =========================================================================
# 8. CHARACTER AND STRING OPERATIONS
# =========================================================================

println("\n=== CHARACTERS AND STRINGS ===")

# Characters
char_example = 'Z'
println("Character: $char_example, Unicode code: $(Int(char_example))")

# String operations
text = "Julia Programming"

# Length
println("\nString length: $(length(text))")

# Access characters
println("First character: $(text[1])")
println("Last character: $(text[end])")
println("Characters 7-16: $(text[7:16])")

# Case conversion
println("Uppercase: $(uppercase(text))")
println("Lowercase: $(lowercase(text))")

# Contains and find
println("Contains 'Program': $(contains(text, "Program"))")
println("Start index of 'Julia': $(findfirst("Julia", text))")

# Replace
new_text = replace(text, "Julia" => "Python")
println("Replace 'Julia' with 'Python': $new_text")

# Split and join
words = split(text, " ")
println("Words: $words")
rejoined = join(words, "-")
println("Joined with '-': $rejoined")

# Repeat
repeated = "Ha" ^ 3
println("'Ha' repeated 3 times: $repeated")

# String concatenation
first_name = "John"
last_name = "Doe"
full_name = first_name * " " * last_name  # Using * operator
full_name_alt = "$first_name $last_name"  # Using interpolation
println("Full name: $full_name")


# =========================================================================
# 9. TYPE CONVERSION AND CASTING
# =========================================================================

println("\n=== TYPE CONVERSION AND CASTING ===")

# 9.1 Convert to Integer
println("--- Converting to Integer ---")
float_value = 3.14
int_from_float = Int(float_value)           # Truncates decimal
int_from_string = parse(Int, "42")

println("Float $float_value → Int: $int_from_float")
println("String '42' → Int: $int_from_string")

# 9.2 Convert to Float
println("\n--- Converting to Float ---")
int_value = 10
float_from_int = Float64(int_value)
float_from_string = parse(Float64, "3.14")

println("Int $int_value → Float: $float_from_int")
println("String '3.14' → Float: $float_from_string")

# 9.3 Convert to String
println("\n--- Converting to String ---")
str_from_int = string(100)
str_from_float = string(3.14159)
str_from_bool = string(true)

println("Int 100 → String: $str_from_int (type: $(typeof(str_from_int)))")
println("Float 3.14159 → String: $str_from_float")
println("Bool true → String: $str_from_bool")

# 9.4 Convert to Boolean
println("\n--- Converting to Boolean ---")
bool_from_int = Bool(1)
bool_from_zero = Bool(0)

println("Int 1 → Bool: $bool_from_int")
println("Int 0 → Bool: $bool_from_zero")

# 9.5 Type checking before conversion
println("\n--- Safe Type Conversion ---")
function safe_parse_int(value)
    try
        return parse(Int, value)
    catch
        println("Cannot convert '$value' to Int")
        return nothing
    end
end

result1 = safe_parse_int("123")
result2 = safe_parse_int("abc")

println("Parse '123': $result1")
println("Parse 'abc': $result2")


# =========================================================================
# 10. OPERATORS
# =========================================================================

println("\n=== OPERATORS ===")

# 10.1 Arithmetic Operators
println("\n--- ARITHMETIC OPERATORS ---")
a, b = 15, 4

println("Addition: $a + $b = $(a + b)")
println("Subtraction: $a - $b = $(a - b)")
println("Multiplication: $a * $b = $(a * b)")
println("Division: $a / $b = $(a / b)")
println("Integer division: $a ÷ $b = $(a ÷ b)")
println("Modulo (remainder): $a % $b = $(a % b)")
println("Exponentiation: $a ^ 2 = $(a ^ 2)")

# 10.2 Comparison Operators
println("\n--- COMPARISON OPERATORS ---")
x, y = 10, 5

println("Equal: $x == $y → $(x == y)")
println("Not equal: $x != $y → $(x != y)")
println("Greater than: $x > $y → $(x > y)")
println("Less than: $x < $y → $(x < y)")
println("Greater or equal: $x >= $y → $(x >= y)")
println("Less or equal: $x <= $y → $(x <= y)")

# 10.3 Logical Operators
println("\n--- LOGICAL OPERATORS ---")
p, q = true, false

println("AND: $p && $q = $(p && q)")
println("OR: $p || $q = $(p || q)")
println("NOT: !$p = $(!p)")
println("NOT: !$q = $(!q)")

# Short-circuit evaluation (important!)
result1 = false && (throw(error("Not evaluated")))  # Second part not evaluated
result2 = true || (throw(error("Not evaluated")))   # Second part not evaluated
println("Short-circuit AND: Works (error not thrown)")
println("Short-circuit OR: Works (error not thrown)")

# 10.4 Assignment Operators
println("\n--- ASSIGNMENT OPERATORS ---")
num = 10
println("Initial: num = $num")

num += 5                                     # num = num + 5
println("After += 5: num = $num")

num -= 3                                     # num = num - 3
println("After -= 3: num = $num")

num *= 2                                     # num = num * 2
println("After *= 2: num = $num")

num ÷= 4                                     # num = num ÷ 4
println("After ÷= 4: num = $num")

# 10.5 Bitwise Operators
println("\n--- BITWISE OPERATORS ---")
m, n = 5, 3  # 5 = 101 (binary), 3 = 011 (binary)

println("AND (&): $m & $n = $(m & n)")      # 101 & 011 = 001 = 1
println("OR (|): $m | $n = $(m | n)")       # 101 | 011 = 111 = 7
println("XOR (⊻): $m ⊻ $n = $(m ⊻ n)")      # 101 ⊻ 011 = 110 = 6

# 10.6 Ternary Operator
println("\n--- TERNARY OPERATOR ---")
age = 20
status = age >= 18 ? "Adult" : "Minor"
println("Age $age → Status: $status")

# 10.7 String Concatenation
println("\n--- STRING CONCATENATION ---")
s1 = "Hello"
s2 = "Julia"
concatenated = s1 * " " * s2               # Using *
interpolated = "$s1 $s2"                    # Using interpolation
println("Using *: $concatenated")
println("Using interpolation: $interpolated")


# =========================================================================
# 11. CONDITIONAL STATEMENTS
# =========================================================================

println("\n=== CONDITIONAL STATEMENTS ===")

# 11.1 if-else statement
println("\n--- IF-ELSE STATEMENT ---")
score = 85

if score >= 90
    grade = "A"
elseif score >= 80
    grade = "B"
elseif score >= 70
    grade = "C"
elseif score >= 60
    grade = "D"
else
    grade = "F"
end

println("Score: $score → Grade: $grade")

# 11.2 if-elseif-else (multiple conditions)
println("\n--- MULTIPLE CONDITIONS ---")
temperature = 25

if temperature > 30
    weather = "Hot"
elseif temperature > 20
    weather = "Warm"
elseif temperature > 10
    weather = "Cool"
else
    weather = "Cold"
end

println("Temperature: $temperature°C → $weather")

# 11.3 Nested if-else
println("\n--- NESTED IF-ELSE ---")
is_student = true
has_discount = false

if is_student
    if has_discount
        price = 50
    else
        price = 75
    end
else
    price = 100
end

println("Is student: $is_student, Has discount: $has_discount → Price: \$$price")

# 11.4 Ternary operator (single-line conditional)
println("\n--- TERNARY OPERATOR ---")
number = 7
result = number % 2 == 0 ? "Even" : "Odd"
println("Number: $number → $result")

# 11.5 Compound conditions
println("\n--- COMPOUND CONDITIONS ---")
age = 25
income = 50000

if age >= 18 && income >= 40000
    eligible = "Yes, eligible for loan"
else
    eligible = "Not eligible"
end

println("Age: $age, Income: \$$income → $eligible")

# 11.6 Using logical operators in conditions
println("\n--- LOGICAL OPERATORS IN CONDITIONS ---")
has_license = true
has_insurance = false
has_vehicle = true

if (has_license && has_vehicle) || has_insurance
    can_drive = "Yes"
else
    can_drive = "No"
end

println("Can drive: $can_drive")


# =========================================================================
# 12. CONTROL STATEMENTS (LOOPS)
# =========================================================================

println("\n=== CONTROL STATEMENTS (LOOPS) ===")

# 12.1 For loop - basic
println("\n--- FOR LOOP - BASIC ---")
println("Counting from 1 to 5:")
for i in 1:5
    print("$i ")
end
println()

# 12.2 For loop - with step
println("\n--- FOR LOOP - WITH STEP ---")
println("Counting by 2s from 0 to 10:")
for i in 0:2:10
    print("$i ")
end
println()

# 12.3 For loop - iterating over array
println("\n--- FOR LOOP - ITERATING OVER ARRAY ---")
fruits = ["Apple", "Banana", "Cherry", "Date"]
for fruit in fruits
    println("- $fruit")
end

# 12.4 For loop - with index (enumerate)
println("\n--- FOR LOOP - WITH INDEX ---")
for (index, fruit) in enumerate(fruits)
    println("$index. $fruit")
end

# 12.5 While loop
println("\n--- WHILE LOOP ---")
count = 1
while count <= 5
    print("$count ")
    count += 1
end
println()

# 12.6 While loop - user input simulation
println("\n--- WHILE LOOP - CONDITION BASED ---")
n = 10
sum_value = 0
while n > 0
    sum_value += n
    n -= 1
end
println("Sum from 1 to 10: $sum_value")

# 12.7 Nested loops
println("\n--- NESTED LOOPS ---")
println("3x3 Multiplication Table:")
for i in 1:3
    for j in 1:3
        print("$(i*j)\t")
    end
    println()
end

# 12.8 Break statement
println("\n--- BREAK STATEMENT ---")
println("Finding first number > 15:")
for i in 1:20
    if i > 15
        println("Found: $i")
        break
    end
end

# 12.9 Continue statement
println("\n--- CONTINUE STATEMENT ---")
println("Printing odd numbers from 1 to 10:")
for i in 1:10
    if i % 2 == 0
        continue  # Skip even numbers
    end
    print("$i ")
end
println()

# 12.10 Do-while equivalent (using break)
println("\n--- DO-WHILE EQUIVALENT ---")
counter = 0
while true
    println("Executing block... counter = $counter")
    counter += 1
    if counter >= 3
        break
    end
end

# 12.11 List comprehension (functional approach)
println("\n--- LIST COMPREHENSION ---")
squares = [x^2 for x in 1:5]
println("Squares of 1-5: $squares")

evens = [x for x in 1:10 if x % 2 == 0]
println("Even numbers 1-10: $evens")

# 12.12 Map and filter
println("\n--- MAP AND FILTER ---")
numbers = [1, 2, 3, 4, 5]
doubled = map(x -> x * 2, numbers)
println("Doubled: $doubled")

filtered = filter(x -> x > 2, numbers)
println("Numbers > 2: $filtered")


# =========================================================================
# 13. BEST PRACTICES SUMMARY
# =========================================================================

println("\n" * "="^70)
println("JULIA BEST PRACTICES SUMMARY")
println("="^70)

best_practices = """
1. NAMING CONVENTIONS:
   ✓ Variables/Functions: use_snake_case (lowercase with underscores)
   ✓ Types/Modules/Constants: CamelCase or UPPER_CASE
   ✗ Avoid single letters (except i, j in loops)

2. COMMENTS:
   ✓ Explain WHY, not WHAT
   ✓ Use clear, descriptive language
   ✓ Keep comments up-to-date with code

3. TYPE SAFETY:
   ✓ Use type annotations in functions: function f(x::Int)
   ✓ Check types before conversions
   ✓ Use const for constants (improves performance)

4. PERFORMANCE:
   ✓ Keep numeric types consistent
   ✓ Avoid type instability
   ✓ Use const for constants

5. READABILITY:
   ✓ Keep functions small and focused
   ✓ Use meaningful variable names
   ✓ Add spaces around operators

6. ERROR HANDLING:
   ✓ Use try-catch for risky operations
   ✓ Provide meaningful error messages
   ✓ Handle edge cases

7. INPUT VALIDATION:
   ✓ Always validate user input
   ✓ Check for correct types
   ✓ Provide feedback for invalid input

8. STRING HANDLING:
   ✓ Use string interpolation with \$
   ✓ Use * for concatenation when needed
   ✓ Use raw strings for paths: raw"C:\\path\\to\\file"

9. LOOPS:
   ✓ Use for loops for iteration with known count
   ✓ Use while loops for condition-based iteration
   ✓ Prefer comprehensions for transformations

10. CONDITIONALS:
    ✓ Keep conditions simple and clear
    ✓ Use ternary operator for simple choices
    ✓ Avoid deep nesting (refactor into functions)
"""

println(best_practices)

# =========================================================================
# 14. PRACTICAL EXAMPLE: STUDENT GRADE CALCULATOR
# =========================================================================

println("\n" * "="^70)
println("PRACTICAL EXAMPLE: STUDENT GRADE CALCULATOR")
println("="^70)

function calculate_grade_with_feedback(student_name::String, marks::Float64)::Tuple{String, String}
    """
    Calculate grade and feedback based on marks.
    
    Arguments:
        student_name: Name of the student (String)
        marks: Marks obtained (Float64, 0-100)
    
    Returns:
        Tuple of (grade, feedback)
    """
    
    # Input validation
    if marks < 0 || marks > 100
        error("Marks must be between 0 and 100")
    end
    
    # Determine grade
    grade = if marks >= 90
        "A"
    elseif marks >= 80
        "B"
    elseif marks >= 70
        "C"
    elseif marks >= 60
        "D"
    else
        "F"
    end
    
    # Determine feedback
    feedback = if marks >= 90
        "Excellent performance! Keep it up!"
    elseif marks >= 80
        "Great work! Very good."
    elseif marks >= 70
        "Good effort. Study more for better results."
    elseif marks >= 60
        "Passing grade. Needs improvement."
    else
        "Failed. Retake the exam."
    end
    
    return (grade, feedback)
end

# Test the function
test_cases = [
    ("Alice", 95.5),
    ("Bob", 85.0),
    ("Charlie", 72.5),
    ("Diana", 65.0),
    ("Edward", 45.0)
]

println("\nStudent Grades Report:\n")
for (name, marks) in test_cases
    grade, feedback = calculate_grade_with_feedback(name, marks)
    @printf("%-15s Marks: %6.1f → Grade: %s → %s\n", name, marks, grade, feedback)
end

println("\n" * "="^70)
println("END OF JULIA BASICS GUIDE")
println("="^70)
