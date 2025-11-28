CC = cc
NAME = philo
FLAGS = -Wall -Wextra -Werror -Iinclude -O3
SRC = src/philosopher.c src/philosopher_utils.c src/philosopher_launcher.c src/philosopher_semaphore.c src/philosopher_operations.c \
      src/philosopher_monitor_routine.c src/philosopher_meals_monitor.c src/philosopher_main.c src/philosopher_init.c src/philosopher_forks.c \
      src/philosopher_flow_control.c src/philosopher_death_handlers.c src/philosopher_cleanup.c src/philosopher_atoi.c src/philosopher_libft.c

OBJS=$(SRC:%.c=%.o)
HEADER = include/philosopher.h

all: $(NAME)

%.o: %.c
	$(CC) $(FLAGS) -c $^ -o $@

$(NAME) : $(OBJS) $(HEADER)
	$(CC) $(FLAGS) $(OBJS) -o $(NAME)

clean :
	rm -rf $(OBJS)

fclean : clean
	rm -rf $(NAME)

re : fclean all


