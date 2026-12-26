package app

import "testing"

func TestSum(t *testing.T) {
	if 1+2 != 3 {
		t.Fatal("wrong sum")
	}
}
