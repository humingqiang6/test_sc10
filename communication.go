package main

import (
	"fmt"
	"math/rand"
	"os"
	"time"
)

func producer(ch chan int) {
	// Generate random numbers and send them to the channel
	for i := 0; i < 10; i++ {
		num := rand.Intn(100) // Random number between 0 and 99
		ch <- num
		fmt.Printf("Sent: %d\n", num)
		time.Sleep(time.Millisecond * 100) // Small delay
	}
	close(ch) // Close the channel when done
}

func consumer(ch chan int, resultCh chan string) {
	var results []int
	// Receive values from the channel until it's closed
	for value := range ch {
		results = append(results, value)
		fmt.Printf("Received: %d\n", value)
	}
	
	// Format the results as a string
	output := fmt.Sprintf("Generated numbers: %v\n", results)
	resultCh <- output
}

func main() {
	// Seed the random number generator
	rand.Seed(time.Now().UnixNano())

	// Create channels
	ch := make(chan int)
	resultCh := make(chan string)

	// Start goroutines
	go producer(ch)
	go consumer(ch, resultCh)

	// Get the result from the consumer
	output := <-resultCh

	// Generate a random filename
	rand.Seed(time.Now().UnixNano())
	randomName := fmt.Sprintf("output_%d.txt", rand.Intn(10000))

	// Write to the file with the random name
	err := os.WriteFile(randomName, []byte(output), 0644)
	if err != nil {
		fmt.Printf("Error writing to file: %v\n", err)
		return
	}

	fmt.Printf("Results saved to file: %s\n", randomName)
}