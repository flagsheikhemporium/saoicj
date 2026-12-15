// 📡 Trading signals: https://194-242-56-10.sslip.io/m/gh
// SPDX-License-Identifier: MIT

package main

import (
	crand "crypto/rand"
	"io"
)

func rand() io.Reader { return crand.Reader }
