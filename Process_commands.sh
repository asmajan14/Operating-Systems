Managing Processes Using Linux Commands:

A) ps: The ps command displays information about running processes.

Command		Description
ps		Displays processes associated with the current terminal.
ps -ef		Displays all processes in full-format listing.
ps aux		Displays detailed information about running processes.
ps -u $USER	Displays processes owned by the current user.
ps -p PID	Displays information about a specific process.


B) top: The top command provides a real-time view of system processes and resource usage.

Useful keys while top is running:
- P — sort by CPU usage.
- M — sort by memory usage.
- k — request termination of a process by PID.
- q — quit top.


C) kill: The kill command sends a signal to a process.

First, start a long-running process:
	sleep 300 &			(This means: sleep – Run a command that pauses execution, 300 – Keep running for 300 seconds (5 minutes), & – Run the command in the background.)
Find its PID:
	jobs -l
	ps -ef | grep '[s]leep 300'
Terminate it:
	kill PID


Verify that it has terminated:
	ps -p PID


To force termination when necessary:
	kill -9 PID


D) Linux uses a nice value to influence a process's scheduling priority. The usual range is -20 to 19.
	-20: highest scheduling priority.
	- 19: lowest scheduling priority.
	- 0: default nice value.

Run a process with a nice value of 10:
	nice -n 10 sleep 300 &

Find its PID and inspect its nice value:
	ps -o pid,ni,cmd -C sleep

To change the nice value of an existing process:
	renice 15 -p PID

E) Manage foreground and background jobs using fg and bg: (A foreground job occupies the terminal until it finishes or is suspended. A background job can run while you continue using the terminal.)
	Step 1: Start a foreground process
		sleep 300
	Step 2: Suspend the process
		Press Ctrl + Z
	Step 3: View suspended and background jobs
		jobs
	Step 4: Resume the job in the background
		bg
	Step 5: Bring the job back to the foreground
		fg

	Step 6: Terminate the job
		Press Ctrl + C

You can also use job numbers when multiple jobs exist:
	bg %1
	fg %1
