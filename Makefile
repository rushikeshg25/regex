.PHONY: all build test clean run

APP_NAME = regx

all: build

build:
	go build -o $(APP_NAME) main.go

test:
	go test ./... -v

clean:
	rm -f $(APP_NAME)

run: build
	./$(APP_NAME) $(ARGS)
