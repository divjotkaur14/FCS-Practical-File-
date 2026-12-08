#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main()
{
    pid_t pid = fork();

    if (pid == 0) {
        printf("Child : created (PID %d)\n", getpid());
        sleep(1);
        printf("Child : exiting with status 7\n");
        exit(7);
    }
    else {
        int status;
        printf("Parent: waiting for child %d\n", pid);
        waitpid(pid, &status, 0);
        if (WIFEXITED(status))
            printf("Parent: child exited normally, status = %d\n",
                   WEXITSTATUS(status));
    }
    return 0;
}
