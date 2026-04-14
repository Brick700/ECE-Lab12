# Number Theory: Addition

In this lab, you’ve learned about One Hot and Binary state machines and how to build them.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Name
Robert Estrada Chavez, Mason Beckman
## Summary
In this lab we created two diffrent of FSM using Binary and One Hot Methods respectively. For Binary we used three flip-flops and kmaps to derive the next state-equations. For One Hot we used five d flip flops and derived the next state starihgt from the logic table without the need of kmaps. We verified they worked using the leds on the board.
## Lab Questions

### Compare and contrast One Hot and Binary encodings
One-Hot is simpler but also using more logic to implement. Binary on the other hand is easier to implent requiring less flip flops, but also uses harer logic to implement and takes more time to derive the next state equations. 
### Which method did your team find easier, and why?
One-Hor was easier since next state could be found using the logic table instead of doing more work using kmaps to derive with Binary. 
### In what conditions would you have to use one over the other? Think about resource utilization on the FPGA.
For small number of states One-hot would be better to implment since logically its easier to derive although it will use more flip flops its alsmot negligble since there is not that many states. For large number of states Binary is btter to implement since it conserve flip flops, a large state could become really expensive if you use more unecessary flip flops. 

