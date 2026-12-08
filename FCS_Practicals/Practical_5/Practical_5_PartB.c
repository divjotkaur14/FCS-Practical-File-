#include <stdio.h>
#include <unistd.h>
#include <sys/wait.h>

int main()
{
    pid_t pid = fork();

    if (pid == 0) {
        printf("Child (PID %d): replacing image with 'ls -l'\n", getpid());
        fflush(stdout);
        execlp("ls", "ls", "-l", NULL);
        perror("exec failed");
    }
    else {
        int status;
        wait(&status);
        printf("Parent (PID %d): child exited with status %d\n",
               getpid(), WEXITSTATUS(status));
    }
    return 0;
}
