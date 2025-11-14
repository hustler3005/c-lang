# Use GCC image to compile C program
FROM gcc:latest AS build

# Set the working directory inside container
WORKDIR /app

# Copy hello.c into the container
COPY hello.c .

# Compile the C file into an executable
RUN gcc hello.c -o hello

# Final stage: minimal runtime image
FROM debian:latest
WORKDIR /app

# Copy compiled binary from previous build stage
COPY --from=build /app/hello .

# Run the program when container starts
CMD ["./hello"]


