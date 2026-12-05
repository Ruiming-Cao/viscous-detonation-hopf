import Round2uBatch2033Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2033G144 : Budget r2033Packed 2033 r2033Den 2304 16 1 := by decide +kernel
private theorem r2033G145 : Budget r2033Packed 2033 r2033Den 2320 16 1 := by decide +kernel
private theorem r2033G146 : Budget r2033Packed 2033 r2033Den 2336 16 1 := by decide +kernel
private theorem r2033G147 : Budget r2033Packed 2033 r2033Den 2352 16 1 := by decide +kernel
private theorem r2033G148 : Budget r2033Packed 2033 r2033Den 2368 16 1 := by decide +kernel
private theorem r2033G149 : Budget r2033Packed 2033 r2033Den 2384 16 1 := by decide +kernel
private theorem r2033G150 : Budget r2033Packed 2033 r2033Den 2400 16 1 := by decide +kernel
private theorem r2033G151 : Budget r2033Packed 2033 r2033Den 2416 16 1 := by decide +kernel
private theorem r2033G152 : Budget r2033Packed 2033 r2033Den 2432 16 1 := by decide +kernel
private theorem r2033G153 : Budget r2033Packed 2033 r2033Den 2448 16 1 := by decide +kernel
private theorem r2033G154 : Budget r2033Packed 2033 r2033Den 2464 16 1 := by decide +kernel
private theorem r2033G155 : Budget r2033Packed 2033 r2033Den 2480 16 1 := by decide +kernel
private theorem r2033G156 : Budget r2033Packed 2033 r2033Den 2496 16 1 := by decide +kernel
private theorem r2033G157 : Budget r2033Packed 2033 r2033Den 2512 16 1 := by decide +kernel
private theorem r2033G158 : Budget r2033Packed 2033 r2033Den 2528 16 1 := by decide +kernel
private theorem r2033G159 : Budget r2033Packed 2033 r2033Den 2544 16 1 := by decide +kernel
private theorem r2033G160 : Budget r2033Packed 2033 r2033Den 2560 16 1 := by decide +kernel
private theorem r2033G161 : Budget r2033Packed 2033 r2033Den 2576 16 1 := by decide +kernel
private theorem r2033G162 : Budget r2033Packed 2033 r2033Den 2592 16 1 := by decide +kernel
private theorem r2033G163 : Budget r2033Packed 2033 r2033Den 2608 16 1 := by decide +kernel
private theorem r2033G164 : Budget r2033Packed 2033 r2033Den 2624 16 1 := by decide +kernel
private theorem r2033G165 : Budget r2033Packed 2033 r2033Den 2640 16 1 := by decide +kernel
private theorem r2033G166 : Budget r2033Packed 2033 r2033Den 2656 16 1 := by decide +kernel
private theorem r2033G167 : Budget r2033Packed 2033 r2033Den 2672 16 1 := by decide +kernel
private theorem r2033G168 : Budget r2033Packed 2033 r2033Den 2688 16 1 := by decide +kernel
private theorem r2033G169 : Budget r2033Packed 2033 r2033Den 2704 4 0 := by decide +kernel
private theorem r2033S2304N32 : Budget r2033Packed 2033 r2033Den 2304 32 2 := @join r2033Packed 2033 r2033Den 2304 16 16 1 1 r2033G144 r2033G145
private theorem r2033S2336N32 : Budget r2033Packed 2033 r2033Den 2336 32 2 := @join r2033Packed 2033 r2033Den 2336 16 16 1 1 r2033G146 r2033G147
private theorem r2033S2368N32 : Budget r2033Packed 2033 r2033Den 2368 32 2 := @join r2033Packed 2033 r2033Den 2368 16 16 1 1 r2033G148 r2033G149
private theorem r2033S2400N32 : Budget r2033Packed 2033 r2033Den 2400 32 2 := @join r2033Packed 2033 r2033Den 2400 16 16 1 1 r2033G150 r2033G151
private theorem r2033S2432N32 : Budget r2033Packed 2033 r2033Den 2432 32 2 := @join r2033Packed 2033 r2033Den 2432 16 16 1 1 r2033G152 r2033G153
private theorem r2033S2464N32 : Budget r2033Packed 2033 r2033Den 2464 32 2 := @join r2033Packed 2033 r2033Den 2464 16 16 1 1 r2033G154 r2033G155
private theorem r2033S2496N32 : Budget r2033Packed 2033 r2033Den 2496 32 2 := @join r2033Packed 2033 r2033Den 2496 16 16 1 1 r2033G156 r2033G157
private theorem r2033S2528N32 : Budget r2033Packed 2033 r2033Den 2528 32 2 := @join r2033Packed 2033 r2033Den 2528 16 16 1 1 r2033G158 r2033G159
private theorem r2033S2560N32 : Budget r2033Packed 2033 r2033Den 2560 32 2 := @join r2033Packed 2033 r2033Den 2560 16 16 1 1 r2033G160 r2033G161
private theorem r2033S2592N32 : Budget r2033Packed 2033 r2033Den 2592 32 2 := @join r2033Packed 2033 r2033Den 2592 16 16 1 1 r2033G162 r2033G163
private theorem r2033S2624N32 : Budget r2033Packed 2033 r2033Den 2624 32 2 := @join r2033Packed 2033 r2033Den 2624 16 16 1 1 r2033G164 r2033G165
private theorem r2033S2656N32 : Budget r2033Packed 2033 r2033Den 2656 32 2 := @join r2033Packed 2033 r2033Den 2656 16 16 1 1 r2033G166 r2033G167
private theorem r2033S2688N20 : Budget r2033Packed 2033 r2033Den 2688 20 1 := @join r2033Packed 2033 r2033Den 2688 16 4 1 0 r2033G168 r2033G169
private theorem r2033S2304N64 : Budget r2033Packed 2033 r2033Den 2304 64 4 := @join r2033Packed 2033 r2033Den 2304 32 32 2 2 r2033S2304N32 r2033S2336N32
private theorem r2033S2368N64 : Budget r2033Packed 2033 r2033Den 2368 64 4 := @join r2033Packed 2033 r2033Den 2368 32 32 2 2 r2033S2368N32 r2033S2400N32
private theorem r2033S2432N64 : Budget r2033Packed 2033 r2033Den 2432 64 4 := @join r2033Packed 2033 r2033Den 2432 32 32 2 2 r2033S2432N32 r2033S2464N32
private theorem r2033S2496N64 : Budget r2033Packed 2033 r2033Den 2496 64 4 := @join r2033Packed 2033 r2033Den 2496 32 32 2 2 r2033S2496N32 r2033S2528N32
private theorem r2033S2560N64 : Budget r2033Packed 2033 r2033Den 2560 64 4 := @join r2033Packed 2033 r2033Den 2560 32 32 2 2 r2033S2560N32 r2033S2592N32
private theorem r2033S2624N64 : Budget r2033Packed 2033 r2033Den 2624 64 4 := @join r2033Packed 2033 r2033Den 2624 32 32 2 2 r2033S2624N32 r2033S2656N32
private theorem r2033S2304N128 : Budget r2033Packed 2033 r2033Den 2304 128 8 := @join r2033Packed 2033 r2033Den 2304 64 64 4 4 r2033S2304N64 r2033S2368N64
private theorem r2033S2432N128 : Budget r2033Packed 2033 r2033Den 2432 128 8 := @join r2033Packed 2033 r2033Den 2432 64 64 4 4 r2033S2432N64 r2033S2496N64
private theorem r2033S2560N128 : Budget r2033Packed 2033 r2033Den 2560 128 8 := @join r2033Packed 2033 r2033Den 2560 64 64 4 4 r2033S2560N64 r2033S2624N64
private theorem r2033S2304N256 : Budget r2033Packed 2033 r2033Den 2304 256 16 := @join r2033Packed 2033 r2033Den 2304 128 128 8 8 r2033S2304N128 r2033S2432N128
private theorem r2033S2560N148 : Budget r2033Packed 2033 r2033Den 2560 148 9 := @join r2033Packed 2033 r2033Den 2560 128 20 8 1 r2033S2560N128 r2033S2688N20
private theorem r2033S2304N404 : Budget r2033Packed 2033 r2033Den 2304 404 25 := @join r2033Packed 2033 r2033Den 2304 256 148 16 9 r2033S2304N256 r2033S2560N148
theorem r2033Part3 : Budget r2033Packed 2033 r2033Den 2304 404 25 := r2033S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
