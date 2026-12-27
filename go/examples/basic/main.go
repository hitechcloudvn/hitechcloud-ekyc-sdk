// Example: credentials come from HITECHCLOUD_EKYC_KEY / HITECHCLOUD_EKYC_SECRET.
package main

import (
	"context"
	"fmt"
	"log"

	ekyc "github.com/hitechcloudvn/hitechcloud-ekyc-sdk/go"
)

func main() {
	client, err := ekyc.NewClient(ekyc.Options{})
	if err != nil {
		log.Fatal(err)
	}
	result, err := client.Usage.GetUsage(context.Background())
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println(result)
}
