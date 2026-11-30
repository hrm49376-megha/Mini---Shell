CC = gcc
CFLAGS = -Wall -Wextra
NAME = minishell

OBJ = functions.o main.o

$(NAME): $(OBJ)
	$(CC) -o $(NAME) $(OBJ)

functions.o: functions.c minishell.h
	$(CC) $(CFLAGS) -c functions.c

main.o: main.c minishell.h
	$(CC) $(CFLAGS) -c main.c

clean:
	rm -f *.o

fclean: clean
	rm -f $(NAME)

re: fclean $(NAME)

.PHONY: clean fclean re