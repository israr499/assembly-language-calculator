.data
	line: .asciiz "\n________________________________________________________________________________\n"
	new_line: .asciiz "\n"
	welcome: .asciiz "\n\tWelcome to the computation world \n\tA project by Shumail , Haris and Talha \n"
	chc: .asciiz "\n\tENTER YOUR CHOICE \n 1) For integers \t2) For floating point values \t3) Exit \n>>>>>>>  "
	inv_inp: .asciiz "\nYou have entered an invalid option \n\t PLEASE TRY AGAIN\n"
	inputing: .asciiz "\n\t\tINPUTING NUMBERS"
	int_num: .asciiz "Enter your number : "
#integers
	int_chc: .asciiz "\nSelect the operation you want to perform \n1)Addition \t2)Subtraction \t3)Multiplication \t4)Division \t5)Factorial \n6)Power Calculation \t7)Root Calculation \t8)HCF \t9)LCM \t10)Back  \n>>>>>>  "
	int_add_prompt: .asciiz "\nEnter the number of integers you want to add : " 
	int_sub_prompt1:    .asciiz "\nEnter the first number : "
	int_sub_prompt2:    .asciiz "Enter the second number : "
	int_mult_prompt: .asciiz "\nEnter the number of integers you want to multiply : "
	int_div_prompt1: .asciiz "\nEnter the first number : " 
	int_div_prompt2: .asciiz "Enter the second number : "
	int_factorial_prompt: .asciiz"\nEnter an integer for factorial calculation : "
	hcf_prompt: .asciiz "\nEnter the first integer for calculating HCF: "
	hcf_prompt2: .asciiz "Enter the second integer for calculating HCF : "
	lcm_prompt: .asciiz "\nEnter the first integer for calculating LCM : "
  	lcm_prompt2: .asciiz "Enter the second integer for calculating LCM : "
  	int_sqroot_prompt: .asciiz "\nEnter a number to find its square root (integer part): "
  	int_power_base_prompt: .asciiz "\nEnter the base value : "
  	int_power_exponent_prompt: .asciiz "Enter the power : " 
	int_add_res: .asciiz "\nThe result of your addition is : "
	int_sub_result:     .asciiz "Subtraction result : "
	int_mult_res: .asciiz "\nThe result of your multiplication is : "
	int_div_result: .asciiz "\nThe result of your division is : "
	int_div_rem: .asciiz "\nAnd the remainder is : "
	int_div_error: .asciiz "\n\tERROR:Can not divide a number by zero\n"
	int_factorial_result: .asciiz"\nThe factorial is : "	
	hcf_result: .asciiz "\nThe HCF is : "
	lcm_result: .asciiz "\nThe LCM is : "
	int_printpower_result: .asciiz "\nThe result of power calculation is : "
	int_printsqroot_result: .asciiz "The integer part of the square root is : "
	backButton: .asciiz "\n<<<<<<<< BACK\n"
	good_bye: .asciiz "\n\tGOOD BYE !!!! HAVE A NICE ONE"
	counter_variable: .word 0
	
#floating points
	float_zero:.double 0.0
	float_chc: .asciiz "\nSelect the operation you want to perform \n1)Addition \t2)Subtraction \t3)Multiplication \t4)Division \t5)BACK  \n>>>>>>  "
	float_add_prompt:  .asciiz "\nEnter the number of floating-point numbers you want to add: "
	float_add_result:   .asciiz "\nAddition result: "
	float_sub_prompt1:    .asciiz "\nEnter the first number : "
	float_sub_prompt2:    .asciiz "Enter the second number : "
	float_sub_result:   .asciiz "\nSubtraction result: "
	float_mult_prompt:  .asciiz "\nEnter the number of floating-point numbers you want to multiply: "
	float_mult_res: .asciiz "\nThe result of your multiplication is : "
	float_div_result: .asciiz "\nThe result of your division is : "
	float_div_prompt1: .asciiz "\nEnter the first number : " 
	float_div_prompt2: .asciiz "Enter the second number : "
	float_div_rem: .asciiz "\nAnd the remainder is : "
	float_div_error: .asciiz "\n\tERROR:Can not divide a number by zero\n"
	float_num: .asciiz "Enter your number : "
	float1:.double 1.00
	

.text 
main:

welcome_msg:
	#print a straight line (for seperation)
	li $v0 , 4
	la $a0 ,line
	syscall
	
	#print the welcome text
	li $v0 , 4
	la $a0 ,welcome
	syscall
	
	#print a straight line (for seperation)	
	li $v0 , 4
	la $a0 ,line
	syscall
choice:
	#print choice window
	li $v0 , 4
	la $a0 , chc
	syscall
	
	#take user input for his choice (integer)
	li $v0 , 5
	syscall
	move $t0 , $v0		# $t0 holds user choice
	
	beq $t0 , 1 , integers_calculation		#if user enter 1 jump to integers_calculation function
	beq $t0 , 2 , float_calculation		#if user enter 2 jump to float_calculation function
	beq $t0 , 3 , exit		#if user enter 3 HALT			
	j invalid_input			#else jump to invalid_input method

#integer calculation choice window
integers_calculation:
	#print choice window
	li $v0 , 4
	la $a0 , int_chc
	syscall
	
	#take user input (integer)
	li $v0 , 5
	syscall
	move $t0 , $v0 		# $t0 now holds the value of new choice 
	
	#branching according to users choice
	beq $t0 , 1 , int_addition
	beq $t0 , 2 , int_subtraction
	beq $t0 , 3 , int_multiplication
	beq $t0 , 4 , int_division
	beq $t0 , 5 , int_factorial
	beq $t0 , 6 , int_powerCalculation
	beq $t0 , 7 , int_rootCalculation
	beq $t0 , 8 , int_hcf
	beq $t0 , 9 , int_lcm
	beq $t0 , 10 , back
	j invalid_input

					#integer adition method
int_addition:
	# number of input input
	li $v0 , 4
	la $a0 , int_add_prompt
	syscall
	
	# taking input
	li $v0 , 5
	syscall
	move $t1 , $v0 		# $t1 holds the amount of numbers user want to add
	
	lw $t0 , counter_variable		# $t0 acts as a counter variable
	
	#inputing number text
	li $v0 , 4
	la $a0 , inputing
	syscall
	
	#print a straight line (for seperation)
	li $v0 , 4
	la $a0 ,line
	syscall
	
	li $t3 , 0			# initilize #t3 for sum

inputing_add_numbers:
	
	beq $t0 , $t1 , int_add_result		#as soon as the counter variable equal to number display the result
	
	#enter number line printing
	li $v0 , 4
	la $a0 , int_num
	syscall
	
	#input number
	li $v0 ,5
	syscall
	move $t2 , $v0			# $t2 holds the number to be added
	
	addi $t0 , $t0 , 1		# increment the counter variable
	add $t3 , $t3 , $t2 		# $t3 holds the sum of the numbers 
	j inputing_add_numbers		#jump again to check if the condition is true
	

int_add_result:

	#print a straight line (to indicate the end of inputing numbers)	
	li $v0 , 4
	la $a0 ,line
	syscall
	
	#result prompt
	li $v0 , 4
	la $a0 , int_add_res
	syscall
	
	#printing the result
	li $v0 , 1
	move $a0 , $t3
	syscall
	
	#adding a new line
	li $v0 , 4
	la $a0 , new_line
	syscall
	
	j integers_calculation
	
	
							#integer subtraction method
# Subtraction of Two Numbers
int_subtraction:
    	# Print prompt for the first number
    	li $v0, 4
    	la $a0, int_sub_prompt1
    	syscall

    	# Read the first number
    	li $v0, 5
    	syscall
    	move $t1, $v0

    	# Print prompt for the second number
    	li $v0, 4
    	la $a0, int_sub_prompt2
    	syscall

    	# Read the second number
    	li $v0, 5
    	syscall
    	move $t2, $v0

    	# Perform subtraction
    	sub $t3, $t1, $t2  # $t3 holds the difference

    	# Display the result
    	li $v0, 4
    	la $a0, int_sub_result
    	syscall

    	# Print the result
    	li $v0, 1
    	move $a0, $t3
    	syscall

    	# Print a new line
    	li $v0, 4
    	la $a0, new_line
    	syscall
	
    	j integers_calculation

						#integer multiplication method
##Multiplication
int_multiplication:
	# number of input input
	li $v0 , 4
	la $a0 , int_mult_prompt
	syscall
	
	# taking input
	li $v0 , 5
	syscall
	move $t1 , $v0 		# $t1 holds the amount of numbers user want to multiply
	
	lw $t0 , counter_variable		# $t0 acts as a counter variable
	
	#inputing number text
	li $v0 , 4
	la $a0 , inputing
	syscall
	
	#print a straight line (for seperation)
	li $v0 , 4
	la $a0 ,line
	syscall
	
	li $t3 , 1			# initilize #t3 for answer

inputing_mult_numbers:
	
	beq $t0 , $t1 , int_mult_result		#as soon as the counter variable equal to number display the result
	
	#enter number line printing
	li $v0 , 4
	la $a0 , int_num
	syscall
	
	#input number
	li $v0 ,5
	syscall
	move $t2 , $v0			# $t2 holds the number to be multiplied
	
	addi $t0 , $t0 , 1		# increment the counter variable
	mul $t3 , $t3 , $t2 		# $t3 holds the product of the numbers 
	j inputing_mult_numbers		#jump again to check if the condition is true
	
int_mult_result:

	#print a straight line (to indicate the end of inputing numbers)	
	li $v0 , 4
	la $a0 ,line
	syscall
	
	#result prompt
	li $v0 , 4
	la $a0 , int_mult_res
	syscall
	
	#printing the result
	li $v0 , 1
	move $a0 , $t3
	syscall
	
	#adding a new line
	li $v0 , 4
	la $a0 , new_line
	syscall
	
	j integers_calculation
	

							#integer division method
# Division of Two Numbers
int_division:
    	# Print prompt for the first number
    	li $v0, 4
    	la $a0, int_div_prompt1
    	syscall

    	# Read the first number
    	li $v0, 5
    	syscall
    	move $t0, $v0

    	# Print prompt for the second number
    	li $v0, 4
    	la $a0, int_div_prompt2
    	syscall

    	# Read the second number
    	li $v0, 5
    	syscall
    	move $t1, $v0

    	# Check for division by zero
    	beqz $t1, division_by_zero_error
	
    	# Perform division
    	div $t0, $t1
    	mflo $t2  # Quotient
    	mfhi $t3  # Remainder

    	# Display the result
    	li $v0, 4
    	la $a0, int_div_result
    	syscall

    	# Print quotient
    	li $v0, 1
    	move $a0, $t2
    	syscall

    	# Print remainder
    	li $v0, 4
    	la $a0, int_div_rem
    	syscall
	
    	li $v0, 1
    	move $a0, $t3
    	syscall

    	# Print a new line
    	li $v0, 4
    	la $a0, new_line
    	syscall

    	j integers_calculation

division_by_zero_error:
    	# Print an error message if division by zero is attempted
    	li $v0, 4
    	la $a0, int_div_error
    	syscall

    	j integers_calculation

#integer factorial method
int_factorial:
	# Prompt for user input
   	li $v0, 4          
   	la $a0, int_factorial_prompt     
   	syscall

   	# Read user input
   	li $v0, 5          
   	syscall
   	move $s0, $v0 
   
   	# Initialize result to 1
   	li $t1, 1                    # initialize result to 1

   	# Initialize counter to 1
   	li $t0, 1                    # initialize counter to 1
   
int_factorial_loop:
   	bgt $t0, $s0, int_factorial_ans  # exit loop if counter >= n

   	mul $t1, $t1, $t0       # result *= counter
   	addi $t0, $t0, 1        # increment counter
   	j int_factorial_loop
   
int_factorial_ans:
   	# Display the result
   	li $v0, 4               
   	la $a0, int_factorial_result       
   	syscall

   	li $v0, 1               
   	move $a0, $t1          
   	syscall
   	
   	#print a new line
    	li $v0 , 4
    	la $a0 , new_line
    	syscall


   	j integers_calculation
   

# Integer Power Calculation
int_powerCalculation:

	# Print prompt for base input
  	li $v0, 4
  	la $a0, int_power_base_prompt
  	syscall

  	# Read base input
  	li $v0, 5
  	syscall
  	move $s0, $v0 

  	# Print prompt for exponent input
  	li $v0, 4
  	la $a0, int_power_exponent_prompt
  	syscall

  	# Read exponent input
  	li $v0, 5
  	syscall
  	move $s1, $v0

  	# Initialize result to 1
  	li $t0, 1

  	# Initialize loop counter to 0
  	li $t1, 0

power_loop:
	# Check if loop counter equals exponent
  	beq $t1, $s1, int_power_result  # If counter equals exponent, exit loop

  	# Multiply result by base
  	mul $t0, $t0, $s0

  	# Increment loop counter
  	addi $t1, $t1, 1

	# Repeat the loop
  	j power_loop

int_power_result:
  	# Print the prompt for the result
  	li $v0, 4
  	la $a0, int_printpower_result
  	syscall

  	# Print the result (integer power)
  	li $v0, 1
  	move $a0, $t0
  	syscall

  	#print a new line
    	li $v0 , 4
    	la $a0 , new_line
    	syscall


  	j integers_calculation  # Jump back to the main program or appropriate section

#integer Root calculation method
int_rootCalculation:
	# Print prompt for input
  	li $v0, 4
  	la $a0, int_sqroot_prompt
  	syscall

  	# Read input
  	li $v0, 5
  	syscall
  	move $s0, $v0 

  	# Initialize variables
  	li $t0, 0      # Initial guess for the square root

loop:
  	# Check if guess squared is greater than or equal to the input
  	mul $t1, $t0, $t0    # $t1 = $t0 * $t0
  	bge $t1, $s0, int_sqroot_result  # If guess squared is >= input, exit loop

  	# Increment guess
  	addi $t0, $t0, 1

	# Repeat the loop
  	j loop

int_sqroot_result:
  	# Print the prompt for the result
  	li $v0, 4
  	la $a0, int_printsqroot_result
  	syscall

  	# Print the result (integer part of the square root)
  	li $v0, 1
  	move $a0, $t0
  	syscall
  	
  	#print a new line
    	li $v0 , 4
    	la $a0 , new_line
    	syscall

  	j integers_calculation

#integer hcf method
int_hcf:
   
   	# Prompt for the first integer
   	li $v0, 4                  
	la $a0, hcf_prompt         
   	syscall

   	# Read the first integer
   	li $v0, 5                  
   	syscall
   	move $s0, $v0             

   	# Prompt for the second integer
   	li $v0, 4                 
   	la $a0, hcf_prompt2        
   	syscall

   	# Read the second integer
   	li $v0, 5                
   	syscall
   	move $s1, $v0              

   	# Calculate the HCF using a loop
   	j hcf_loop
	
   	#HCF(Highest Common Factor) loop method
hcf_loop:
   	beq $s1, $zero, hcf_done   # if second integer is 0, HCF is the first integer
	
   	rem $t0, $s0, $s1          # remainder of first integer divided by second integer
   	move $s0, $s1              # update first integer to be the second integer
   	move $s1, $t0              # update second integer to be the remainder

   	j hcf_loop

hcf_done:
   	# Display the result
   	li $v0, 4                  
   	la $a0, hcf_result         
   	syscall

   	li $v0, 1                  
   	move $a0, $s0              
   	syscall
   	
   	#print a new line
    	li $v0 , 4
    	la $a0 , new_line
    	syscall


	j integers_calculation

# LCM Calculation
int_lcm:
    	# Prompt for the first integer
    	li $v0, 4
    	la $a0, lcm_prompt
    	syscall

    	# Read the first integer
    	li $v0, 5
    	syscall
    	move $s0, $v0

    	# Prompt for the second integer
    	li $v0, 4
    	la $a0, lcm_prompt2
    	syscall

    	# Read the second integer
    	li $v0, 5
    	syscall
    	move $s1, $v0

    	# Calculate the LCM using the formula LCM(a, b) = |a * b| / GCD(a, b)
    	# Calculate GCD(a, b) using Euclidean Algorithm
    	move $t0, $s0  # t0 = a
    	move $t1, $s1  # t1 = b

gcd_loop:
    	beq $t1, $zero, lcm_done  # if b is 0, GCD is a

    	rem $t2, $t0, $t1  # t2 = remainder of a / b	
    	move $t0, $t1      # a becomes b
    	move $t1, $t2      # b becomes remainder

    	j gcd_loop

lcm_done:
    	# Calculate LCM = |a * b| / GCD(a, b)
    	mul $t3, $s0, $s1  # t3 = a * b
    	div $t3, $t0       # t3 = LCM

    	mflo $t3           # move the result to t3

    	# Display the result
    	li $v0, 4
    	la $a0, lcm_result
    	syscall

    	li $v0, 1
    	move $a0, $t3
    	syscall
    	
    	#print a new line
    	li $v0 , 4
    	la $a0 , new_line
    	syscall

    	j integers_calculation

#back
back:
	#print the back button
	li $v0 , 4
	la $a0 , backButton
	syscall

	j choice 	#jump back to choice window


							##FLOAT CALCULATIONS
#float calculation choice window
float_calculation:
#print choice window
	li $v0 , 4
	la $a0 , float_chc
	syscall
	
	#take user input (float)
	li $v0 , 5
	syscall
	move $t0 , $v0 		# $t0 now holds the value of new choice 
	
	#branching according to users choice
	beq $t0 , 1 , float_addition
	beq $t0 , 2 , float_subtraction
	beq $t0 , 3 , float_multiplication
	beq $t0 , 4 , float_division
	beq $t0 , 5 , back
	j invalid_input

							#float addition
float_addition:
    	# Print prompt for the number of floating-point numbers
    	li $v0, 4
    	la $a0, float_add_prompt
    	syscall
    	
    	# Read the number of floating-point numbers to add
    	li $v0, 5
    	syscall
    	move $t1, $v0  # $t1 holds the amount of numbers user wants to add
    
    	#inputing number text
	li $v0 , 4
	la $a0 , inputing
	syscall
	
	#print a straight line (for seperation)
	li $v0 , 4
	la $a0 ,line
	syscall

    	li $t0, 0  # $t0 acts as a counter variable
	l.d $f2, float_zero  # $f2 holds the sum

inputing_float_numbers:
    	beq $t0, $t1, float_add_res  # As soon as the counter variable equals the number, display the result

    	# Enter number line printing
    	li $v0, 4
    	la $a0, int_num
    	syscall

    	# Input floating-point number
    	li $v0, 7
    	syscall
    	mov.d $f4, $f0  # Move the float input to $f4

    	addi $t0, $t0, 1  # Increment the counter variable
    	add.d $f2, $f2, $f4  # $f2 holds the sum of the numbers
    	j inputing_float_numbers  # Jump again to check if the condition is true

float_add_res:
	#print a straight line (to indicate the end of inputing numbers)	
	li $v0 , 4
	la $a0 ,line
	syscall

    	# Display the result
    	li $v0, 4
    	la $a0, float_add_result
    	syscall

    	# Print the result
    	li $v0, 3
    	mov.d $f12, $f2
    	syscall

    	# Print a new line
    	li $v0, 4
    	la $a0, new_line
    	syscall

    	j float_calculation

	
						#Float Subtraction
#Float Subtraction method
float_subtraction:
	# Print prompt for the first number
	
	li $v0,4				
	la $a0,float_sub_prompt1
	syscall 
	
	# Read the first number
	
	li $v0,7
	syscall
	mov.d $f2,$f0   #$f2 holds first float number
	
	# Print prompt for the second number
	li $v0, 4
    	la $a0, float_sub_prompt2
    	syscall

    	# Read the second number
    	li $v0, 7
    	syscall
    	mov.d $f4,$f0 #$f4 holds second float number
    	
    	# Perform subtraction
    	sub.d $f6,$f2,$f4  # $f6 holds the difference
    	
    	# Display the result
    	li $v0, 4
    	la $a0, float_sub_result
    	syscall

    	# Print the result
    	li $v0, 3
    	mov.d $f12, $f6   #moving $f6 to $f12 for printing
    	syscall

    	# Print a new line
    	li $v0, 4
    	la $a0, new_line
    	syscall
	
    	j float_calculation
    	
    	
						
						#Float multiplication
#Float multiplication method
float_multiplication:
#number input 
	li $v0,4
	la $a0,float_mult_prompt
	syscall
	
	li $v0,5
	syscall
	move $t1,$v0   #$t1 Holds the amount of numbers user want to multiply
						
	lw $t0,counter_variable  #$t0 acts as counter variable
	
	#inputing number text
	li $v0 , 4
	la $a0 , inputing
	syscall
	
	#print a straight line (for seperation)
	li $v0 , 4
	la $a0 ,line
	syscall
	
	ldc1 $f4, float1
	

floating_mult_numbers:
	
	beq $t0 , $t1 , float_mult_result	#as soon as the 
	#counter variable equal to number display the result
	
	#enter number line printing
	li $v0 , 4
	la $a0 , float_num
	syscall
	
	#input number
	li $v0 ,7
	syscall
	mov.d $f2 , $f0		 # $f2 holds the number to be multiplied
	addi $t0,$t0,1 		# increment the counter variable
	mul.d $f4,$f4,$f2 	#$f4 holds the product of the numbers 
	j floating_mult_numbers		#jump again to check if the condition is true
		
float_mult_result:

	#print a straight line (to indicate the end of inputing numbers)	
	li $v0 , 4
	la $a0 ,line
	syscall	
	
	#result prompt
	li $v0 , 4
	la $a0 , float_mult_res
	syscall
	
	#printing the result
	li $v0 , 3
	mov.d $f12 , $f4
	syscall
										
	#adding a new line
	li $v0 , 4
	la $a0 , new_line
	syscall
	
	j float_calculation			
				#Float division
#Float division method
float_division:
	# Print prompt for the first number
    	li $v0, 4
    	la $a0, float_div_prompt1
    	syscall

    	# Read the first number
    	li $v0, 7
    	syscall
    	mov.d $f2, $f0		#$f2 holds first float number

    	# Print prompt for the second number
    	li $v0, 4
    	la $a0, float_div_prompt2
    	syscall

    	# Read the second number
    	li $v0, 7
    	syscall
    	move $t1,$v0
    	mov.d $f4, $f0  	#$f4 holds first float number
    	
    	# Check for division by zero
    	beqz $t1, division_by_zero_error
 
 	# Perform division
    	div.d $f10,$f2, $f4   
    	

	# Display the result
    	li $v0, 4
    	la $a0, float_div_result
    	syscall

    	# Print Result
    	li $v0, 3
    	mov.d $f12, $f10
    	syscall

    
    	# Print a new line
    	li $v0, 4
    	la $a0, new_line
    	syscall
    	
    	j float_calculation
    	
    	
invalid_input:
	#print the invalid input msg
	li $v0 , 4
	la $a0 , inv_inp
	syscall
	
	j choice 	#jump to choice window
exit:
	#print good bye msg
	li $v0, 4
	la $a0 , good_bye
	syscall
	
	#Halt the program
	li $v0 , 10
	syscall
