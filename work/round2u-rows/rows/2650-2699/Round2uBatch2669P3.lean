import Round2uBatch2669Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2669G144 : Budget r2669Packed 2669 r2669Den 2304 16 1 := by decide +kernel
private theorem r2669G145 : Budget r2669Packed 2669 r2669Den 2320 16 1 := by decide +kernel
private theorem r2669G146 : Budget r2669Packed 2669 r2669Den 2336 16 1 := by decide +kernel
private theorem r2669G147 : Budget r2669Packed 2669 r2669Den 2352 16 1 := by decide +kernel
private theorem r2669G148 : Budget r2669Packed 2669 r2669Den 2368 16 2 := by decide +kernel
private theorem r2669G149 : Budget r2669Packed 2669 r2669Den 2384 16 46 := by decide +kernel
private theorem r2669G150 : Budget r2669Packed 2669 r2669Den 2400 16 13 := by decide +kernel
private theorem r2669G151 : Budget r2669Packed 2669 r2669Den 2416 16 18 := by decide +kernel
private theorem r2669G152 : Budget r2669Packed 2669 r2669Den 2432 16 17 := by decide +kernel
private theorem r2669G153 : Budget r2669Packed 2669 r2669Den 2448 16 21 := by decide +kernel
private theorem r2669G154 : Budget r2669Packed 2669 r2669Den 2464 16 10 := by decide +kernel
private theorem r2669G155 : Budget r2669Packed 2669 r2669Den 2480 16 15 := by decide +kernel
private theorem r2669G156 : Budget r2669Packed 2669 r2669Den 2496 16 24 := by decide +kernel
private theorem r2669G157 : Budget r2669Packed 2669 r2669Den 2512 16 27 := by decide +kernel
private theorem r2669G158 : Budget r2669Packed 2669 r2669Den 2528 16 29 := by decide +kernel
private theorem r2669G159 : Budget r2669Packed 2669 r2669Den 2544 16 50 := by decide +kernel
private theorem r2669G160 : Budget r2669Packed 2669 r2669Den 2560 16 54 := by decide +kernel
private theorem r2669G161 : Budget r2669Packed 2669 r2669Den 2576 16 32 := by decide +kernel
private theorem r2669G162 : Budget r2669Packed 2669 r2669Den 2592 16 59 := by decide +kernel
private theorem r2669G163 : Budget r2669Packed 2669 r2669Den 2608 16 61 := by decide +kernel
private theorem r2669G164 : Budget r2669Packed 2669 r2669Den 2624 16 158 := by decide +kernel
private theorem r2669G165 : Budget r2669Packed 2669 r2669Den 2640 16 196 := by decide +kernel
private theorem r2669G166 : Budget r2669Packed 2669 r2669Den 2656 16 192 := by decide +kernel
private theorem r2669G167 : Budget r2669Packed 2669 r2669Den 2672 16 133 := by decide +kernel
private theorem r2669G168 : Budget r2669Packed 2669 r2669Den 2688 16 5 := by decide +kernel
private theorem r2669G169 : Budget r2669Packed 2669 r2669Den 2704 4 0 := by decide +kernel
private theorem r2669S2304N32 : Budget r2669Packed 2669 r2669Den 2304 32 2 := @join r2669Packed 2669 r2669Den 2304 16 16 1 1 r2669G144 r2669G145
private theorem r2669S2336N32 : Budget r2669Packed 2669 r2669Den 2336 32 2 := @join r2669Packed 2669 r2669Den 2336 16 16 1 1 r2669G146 r2669G147
private theorem r2669S2368N32 : Budget r2669Packed 2669 r2669Den 2368 32 48 := @join r2669Packed 2669 r2669Den 2368 16 16 2 46 r2669G148 r2669G149
private theorem r2669S2400N32 : Budget r2669Packed 2669 r2669Den 2400 32 31 := @join r2669Packed 2669 r2669Den 2400 16 16 13 18 r2669G150 r2669G151
private theorem r2669S2432N32 : Budget r2669Packed 2669 r2669Den 2432 32 38 := @join r2669Packed 2669 r2669Den 2432 16 16 17 21 r2669G152 r2669G153
private theorem r2669S2464N32 : Budget r2669Packed 2669 r2669Den 2464 32 25 := @join r2669Packed 2669 r2669Den 2464 16 16 10 15 r2669G154 r2669G155
private theorem r2669S2496N32 : Budget r2669Packed 2669 r2669Den 2496 32 51 := @join r2669Packed 2669 r2669Den 2496 16 16 24 27 r2669G156 r2669G157
private theorem r2669S2528N32 : Budget r2669Packed 2669 r2669Den 2528 32 79 := @join r2669Packed 2669 r2669Den 2528 16 16 29 50 r2669G158 r2669G159
private theorem r2669S2560N32 : Budget r2669Packed 2669 r2669Den 2560 32 86 := @join r2669Packed 2669 r2669Den 2560 16 16 54 32 r2669G160 r2669G161
private theorem r2669S2592N32 : Budget r2669Packed 2669 r2669Den 2592 32 120 := @join r2669Packed 2669 r2669Den 2592 16 16 59 61 r2669G162 r2669G163
private theorem r2669S2624N32 : Budget r2669Packed 2669 r2669Den 2624 32 354 := @join r2669Packed 2669 r2669Den 2624 16 16 158 196 r2669G164 r2669G165
private theorem r2669S2656N32 : Budget r2669Packed 2669 r2669Den 2656 32 325 := @join r2669Packed 2669 r2669Den 2656 16 16 192 133 r2669G166 r2669G167
private theorem r2669S2688N20 : Budget r2669Packed 2669 r2669Den 2688 20 5 := @join r2669Packed 2669 r2669Den 2688 16 4 5 0 r2669G168 r2669G169
private theorem r2669S2304N64 : Budget r2669Packed 2669 r2669Den 2304 64 4 := @join r2669Packed 2669 r2669Den 2304 32 32 2 2 r2669S2304N32 r2669S2336N32
private theorem r2669S2368N64 : Budget r2669Packed 2669 r2669Den 2368 64 79 := @join r2669Packed 2669 r2669Den 2368 32 32 48 31 r2669S2368N32 r2669S2400N32
private theorem r2669S2432N64 : Budget r2669Packed 2669 r2669Den 2432 64 63 := @join r2669Packed 2669 r2669Den 2432 32 32 38 25 r2669S2432N32 r2669S2464N32
private theorem r2669S2496N64 : Budget r2669Packed 2669 r2669Den 2496 64 130 := @join r2669Packed 2669 r2669Den 2496 32 32 51 79 r2669S2496N32 r2669S2528N32
private theorem r2669S2560N64 : Budget r2669Packed 2669 r2669Den 2560 64 206 := @join r2669Packed 2669 r2669Den 2560 32 32 86 120 r2669S2560N32 r2669S2592N32
private theorem r2669S2624N64 : Budget r2669Packed 2669 r2669Den 2624 64 679 := @join r2669Packed 2669 r2669Den 2624 32 32 354 325 r2669S2624N32 r2669S2656N32
private theorem r2669S2304N128 : Budget r2669Packed 2669 r2669Den 2304 128 83 := @join r2669Packed 2669 r2669Den 2304 64 64 4 79 r2669S2304N64 r2669S2368N64
private theorem r2669S2432N128 : Budget r2669Packed 2669 r2669Den 2432 128 193 := @join r2669Packed 2669 r2669Den 2432 64 64 63 130 r2669S2432N64 r2669S2496N64
private theorem r2669S2560N128 : Budget r2669Packed 2669 r2669Den 2560 128 885 := @join r2669Packed 2669 r2669Den 2560 64 64 206 679 r2669S2560N64 r2669S2624N64
private theorem r2669S2304N256 : Budget r2669Packed 2669 r2669Den 2304 256 276 := @join r2669Packed 2669 r2669Den 2304 128 128 83 193 r2669S2304N128 r2669S2432N128
private theorem r2669S2560N148 : Budget r2669Packed 2669 r2669Den 2560 148 890 := @join r2669Packed 2669 r2669Den 2560 128 20 885 5 r2669S2560N128 r2669S2688N20
private theorem r2669S2304N404 : Budget r2669Packed 2669 r2669Den 2304 404 1166 := @join r2669Packed 2669 r2669Den 2304 256 148 276 890 r2669S2304N256 r2669S2560N148
theorem r2669Part3 : Budget r2669Packed 2669 r2669Den 2304 404 1166 := r2669S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
