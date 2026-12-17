" asciiart / Smalltalk (gst 3.2.5) "

hex := '0123456789ABCDEF '.

mandel := [ :i :a :b |
	i > 15
	ifTrue: [ i ]
	ifFalse: [
		x := (a * a) - (b * b) + ca.
		y := 2 * a * b + cb.
		((x * x) + (y * y)) > 4
		ifTrue: [ i ]
		ifFalse: [ mandel value: i+1 value: x value: y. ].
	].
].

(-12 to: 12) do: [ :y |
	(-39 to: 39) do: [ :x |
		ca := x * 0.0458.
		cb := y * 0.08333.
		i := mandel value: 0 value: ca value: cb.
		Transcript show: (hex at: i+1) asString.
	].
	Transcript cr.
].
