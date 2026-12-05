import Round2uBatch2320Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2320G144 : Budget r2320Packed 2320 r2320Den 2304 16 2 := by decide +kernel
private theorem r2320G145 : Budget r2320Packed 2320 r2320Den 2320 16 10 := by decide +kernel
private theorem r2320G146 : Budget r2320Packed 2320 r2320Den 2336 16 7 := by decide +kernel
private theorem r2320G147 : Budget r2320Packed 2320 r2320Den 2352 16 4 := by decide +kernel
private theorem r2320G148 : Budget r2320Packed 2320 r2320Den 2368 16 4 := by decide +kernel
private theorem r2320G149 : Budget r2320Packed 2320 r2320Den 2384 16 2 := by decide +kernel
private theorem r2320G150 : Budget r2320Packed 2320 r2320Den 2400 16 2 := by decide +kernel
private theorem r2320G151 : Budget r2320Packed 2320 r2320Den 2416 16 2 := by decide +kernel
private theorem r2320G152 : Budget r2320Packed 2320 r2320Den 2432 16 3 := by decide +kernel
private theorem r2320G153 : Budget r2320Packed 2320 r2320Den 2448 16 2 := by decide +kernel
private theorem r2320G154 : Budget r2320Packed 2320 r2320Den 2464 16 1 := by decide +kernel
private theorem r2320G155 : Budget r2320Packed 2320 r2320Den 2480 16 1 := by decide +kernel
private theorem r2320G156 : Budget r2320Packed 2320 r2320Den 2496 16 1 := by decide +kernel
private theorem r2320G157 : Budget r2320Packed 2320 r2320Den 2512 16 2 := by decide +kernel
private theorem r2320G158 : Budget r2320Packed 2320 r2320Den 2528 16 3 := by decide +kernel
private theorem r2320G159 : Budget r2320Packed 2320 r2320Den 2544 16 2 := by decide +kernel
private theorem r2320G160 : Budget r2320Packed 2320 r2320Den 2560 16 2 := by decide +kernel
private theorem r2320G161 : Budget r2320Packed 2320 r2320Den 2576 16 5 := by decide +kernel
private theorem r2320G162 : Budget r2320Packed 2320 r2320Den 2592 16 2 := by decide +kernel
private theorem r2320G163 : Budget r2320Packed 2320 r2320Den 2608 16 6 := by decide +kernel
private theorem r2320G164 : Budget r2320Packed 2320 r2320Den 2624 16 9 := by decide +kernel
private theorem r2320G165 : Budget r2320Packed 2320 r2320Den 2640 16 11 := by decide +kernel
private theorem r2320G166 : Budget r2320Packed 2320 r2320Den 2656 16 15 := by decide +kernel
private theorem r2320G167 : Budget r2320Packed 2320 r2320Den 2672 16 9 := by decide +kernel
private theorem r2320G168 : Budget r2320Packed 2320 r2320Den 2688 16 1 := by decide +kernel
private theorem r2320G169 : Budget r2320Packed 2320 r2320Den 2704 4 0 := by decide +kernel
private theorem r2320S2304N32 : Budget r2320Packed 2320 r2320Den 2304 32 12 := @join r2320Packed 2320 r2320Den 2304 16 16 2 10 r2320G144 r2320G145
private theorem r2320S2336N32 : Budget r2320Packed 2320 r2320Den 2336 32 11 := @join r2320Packed 2320 r2320Den 2336 16 16 7 4 r2320G146 r2320G147
private theorem r2320S2368N32 : Budget r2320Packed 2320 r2320Den 2368 32 6 := @join r2320Packed 2320 r2320Den 2368 16 16 4 2 r2320G148 r2320G149
private theorem r2320S2400N32 : Budget r2320Packed 2320 r2320Den 2400 32 4 := @join r2320Packed 2320 r2320Den 2400 16 16 2 2 r2320G150 r2320G151
private theorem r2320S2432N32 : Budget r2320Packed 2320 r2320Den 2432 32 5 := @join r2320Packed 2320 r2320Den 2432 16 16 3 2 r2320G152 r2320G153
private theorem r2320S2464N32 : Budget r2320Packed 2320 r2320Den 2464 32 2 := @join r2320Packed 2320 r2320Den 2464 16 16 1 1 r2320G154 r2320G155
private theorem r2320S2496N32 : Budget r2320Packed 2320 r2320Den 2496 32 3 := @join r2320Packed 2320 r2320Den 2496 16 16 1 2 r2320G156 r2320G157
private theorem r2320S2528N32 : Budget r2320Packed 2320 r2320Den 2528 32 5 := @join r2320Packed 2320 r2320Den 2528 16 16 3 2 r2320G158 r2320G159
private theorem r2320S2560N32 : Budget r2320Packed 2320 r2320Den 2560 32 7 := @join r2320Packed 2320 r2320Den 2560 16 16 2 5 r2320G160 r2320G161
private theorem r2320S2592N32 : Budget r2320Packed 2320 r2320Den 2592 32 8 := @join r2320Packed 2320 r2320Den 2592 16 16 2 6 r2320G162 r2320G163
private theorem r2320S2624N32 : Budget r2320Packed 2320 r2320Den 2624 32 20 := @join r2320Packed 2320 r2320Den 2624 16 16 9 11 r2320G164 r2320G165
private theorem r2320S2656N32 : Budget r2320Packed 2320 r2320Den 2656 32 24 := @join r2320Packed 2320 r2320Den 2656 16 16 15 9 r2320G166 r2320G167
private theorem r2320S2688N20 : Budget r2320Packed 2320 r2320Den 2688 20 1 := @join r2320Packed 2320 r2320Den 2688 16 4 1 0 r2320G168 r2320G169
private theorem r2320S2304N64 : Budget r2320Packed 2320 r2320Den 2304 64 23 := @join r2320Packed 2320 r2320Den 2304 32 32 12 11 r2320S2304N32 r2320S2336N32
private theorem r2320S2368N64 : Budget r2320Packed 2320 r2320Den 2368 64 10 := @join r2320Packed 2320 r2320Den 2368 32 32 6 4 r2320S2368N32 r2320S2400N32
private theorem r2320S2432N64 : Budget r2320Packed 2320 r2320Den 2432 64 7 := @join r2320Packed 2320 r2320Den 2432 32 32 5 2 r2320S2432N32 r2320S2464N32
private theorem r2320S2496N64 : Budget r2320Packed 2320 r2320Den 2496 64 8 := @join r2320Packed 2320 r2320Den 2496 32 32 3 5 r2320S2496N32 r2320S2528N32
private theorem r2320S2560N64 : Budget r2320Packed 2320 r2320Den 2560 64 15 := @join r2320Packed 2320 r2320Den 2560 32 32 7 8 r2320S2560N32 r2320S2592N32
private theorem r2320S2624N64 : Budget r2320Packed 2320 r2320Den 2624 64 44 := @join r2320Packed 2320 r2320Den 2624 32 32 20 24 r2320S2624N32 r2320S2656N32
private theorem r2320S2304N128 : Budget r2320Packed 2320 r2320Den 2304 128 33 := @join r2320Packed 2320 r2320Den 2304 64 64 23 10 r2320S2304N64 r2320S2368N64
private theorem r2320S2432N128 : Budget r2320Packed 2320 r2320Den 2432 128 15 := @join r2320Packed 2320 r2320Den 2432 64 64 7 8 r2320S2432N64 r2320S2496N64
private theorem r2320S2560N128 : Budget r2320Packed 2320 r2320Den 2560 128 59 := @join r2320Packed 2320 r2320Den 2560 64 64 15 44 r2320S2560N64 r2320S2624N64
private theorem r2320S2304N256 : Budget r2320Packed 2320 r2320Den 2304 256 48 := @join r2320Packed 2320 r2320Den 2304 128 128 33 15 r2320S2304N128 r2320S2432N128
private theorem r2320S2560N148 : Budget r2320Packed 2320 r2320Den 2560 148 60 := @join r2320Packed 2320 r2320Den 2560 128 20 59 1 r2320S2560N128 r2320S2688N20
private theorem r2320S2304N404 : Budget r2320Packed 2320 r2320Den 2304 404 108 := @join r2320Packed 2320 r2320Den 2304 256 148 48 60 r2320S2304N256 r2320S2560N148
theorem r2320Part3 : Budget r2320Packed 2320 r2320Den 2304 404 108 := r2320S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
