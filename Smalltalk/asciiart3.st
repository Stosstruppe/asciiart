" asciiart Smalltalk (gst 3.2.5) "
BlockClosure extend [ valueWithExit [ self value: [ ^ self ] ] ].
(-12 to: 12) do: [ :y |
	(-39 to: 39) do: [ :x |
		ca := x * 0.0458.
		cb := y * 0.08333.
		a := ca.
		b := cb.
		s := ' '.
		[ :exit |
			(0 to: 15) do: [ :i |
				t := (a * a) - (b * b) + ca.
				b := 2 * a * b + cb.
				a := t.
				((a * a) + (b * b)) > 4 ifTrue: [
					s := (Character digitValue: i) asString.
					exit value.
				].
			].
		] valueWithExit.
		Transcript show: s.
	].
	Transcript cr.
].
