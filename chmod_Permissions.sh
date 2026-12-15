chmod +x file_name.txt #adds execute permission for everyone (owner, group, and others), while leaving other permissions unchanged.

chmod 775 file_name.txt 
#chmod 775 file_name.txt sets permissions explicitly:- Owner: 7 = read (4) + write (2) + execute (1)
# Group: 7 = read + write + execute
# Others: 5 = read (4) + execute (1)

	read: 4
	write: 2
	execute: 1
