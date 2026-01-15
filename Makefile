CC      = gcc
CFLAGS  = -Wall -Wextra -Wpedantic -g
LDFLAGS = -pthread

SRC_DIR = src
SERVER  = serveur
CLIENT  = client

SERVER_SRC = $(SRC_DIR)/serveur.c
CLIENT_SRC = $(SRC_DIR)/client.c

SERVER_OBJ = $(SRC_DIR)/serveur.o
CLIENT_OBJ = $(SRC_DIR)/client.o

all: $(SERVER) $(CLIENT)

$(SERVER): $(SERVER_OBJ)
	$(CC) $(CFLAGS) -o $@ $^ $(LDFLAGS)

$(CLIENT): $(CLIENT_OBJ)
	$(CC) $(CFLAGS) -o $@ $^ $(LDFLAGS)

$(SERVER_OBJ): $(SERVER_SRC)
	$(CC) $(CFLAGS) -c $< -o $@

$(CLIENT_OBJ): $(CLIENT_SRC)
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(SERVER) $(CLIENT) $(SERVER_OBJ) $(CLIENT_OBJ)

re: clean all

.PHONY: all clean re

