1. fork(): Creates a new child process. It returns:
   - 0 to the child process.
   - Child's PID to the parent process.
   - -1 if process creation fails.
2. exec(): Replaces the child process's program with a new program. Here, execlp() executes the Linux ls -l command.
3. wait(): Makes the parent process wait until the child process terminates.


Compilation and Execution:
Open the Linux terminal and execute:
	gcc process.c -o process		
	./process
