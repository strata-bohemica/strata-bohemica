extends RefCounted
## Short animal calls for the spatial sources (SB-020), made by script so nothing is shipped and the result is
## deterministic. Mono by design: a phone speaker, headphones and the web all get one clean signal, and the 3D player
## only adds position. These are provisional stand-ins (class F; SB-022 may replace them with recordings).

const RATE := 22050
const PEAK := 0.8

## A species' call as a mono 16-bit stream with no loop. `seed` moves the individual call (same seed, same samples).
static func animal_call(species: String, seed: int = 0, rate: int = RATE) -> AudioStreamWAV:
	var seconds := 0.0
	match species:
		"cattle": seconds = 1.15
		"sheep": seconds = 0.75
		"pig": seconds = 0.42
		"dog": seconds = 0.62
		_: seconds = 0.5
	var n := int(seconds * rate)
	var samples := PackedFloat32Array()
	samples.resize(n)
	var rng := (seed * 2654435761 + 0x9E3779B1) & 0xFFFFFFFF
	if rng == 0:
		rng = 1
	var phase := 0.0
	var low := 0.0
	for i in n:
		var t := float(i) / float(rate)
		var u := float(i) / float(n)
		rng = (rng * 1664525 + 1013904223) & 0xFFFFFFFF
		var noise := float(rng >> 8) * (1.0 / 8388608.0) - 1.0
		low += 0.08 * (noise - low)
		var env := sin(PI * u)
		env *= env
		var x := 0.0
		match species:
			"cattle":
				var f := 112.0 + 18.0 * sin(TAU * 1.1 * t) + 8.0 * u
				phase += TAU * f / float(rate)
				x = sin(phase) + 0.35 * sin(2.0 * phase) + 0.15 * sin(3.0 * phase) + 0.05 * low
			"sheep":
				var f := 390.0 + 55.0 * sin(TAU * 7.5 * t) + 90.0 * u
				phase += TAU * f / float(rate)
				x = sin(phase) + 0.25 * sin(2.0 * phase) + 0.08 * low
			"pig":
				var f := 86.0 + 18.0 * sin(TAU * 12.0 * t)
				phase += TAU * f / float(rate)
				var grunt := 0.55 + 0.45 * sin(TAU * 5.0 * t)
				x = (sin(phase) + 0.5 * low) * grunt
			"dog":
				var bt := fposmod(t, 0.31)
				var bark := 0.0
				if bt < 0.14:
					var be := sin(PI * bt / 0.14)
					bark = be * be
				var f := 190.0 + 70.0 * bt
				phase += TAU * f / float(rate)
				x = (sin(phase) + 0.7 * sin(2.0 * phase) + 0.5 * low) * bark
			_:
				phase += TAU * 220.0 / float(rate)
				x = sin(phase) * 0.5
		samples[i] = x * env
	var peak := 0.0
	for v in samples:
		peak = maxf(peak, absf(v))
	var scale := PEAK / maxf(peak, 1e-9)
	var data := PackedByteArray()
	data.resize(n * 2)
	for i in n:
		data.encode_s16(i * 2, clampi(int(roundf(samples[i] * scale * 32767.0)), -32768, 32767))
	var w := AudioStreamWAV.new()
	w.format = AudioStreamWAV.FORMAT_16_BITS
	w.mix_rate = rate
	w.stereo = false
	w.data = data
	w.loop_mode = AudioStreamWAV.LOOP_DISABLED
	return w
