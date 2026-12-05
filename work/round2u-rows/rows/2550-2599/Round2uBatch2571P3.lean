import Round2uBatch2571Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2571G144 : Budget r2571Packed 2571 r2571Den 2304 16 1 := by decide +kernel
private theorem r2571G145 : Budget r2571Packed 2571 r2571Den 2320 16 1 := by decide +kernel
private theorem r2571G146 : Budget r2571Packed 2571 r2571Den 2336 16 1 := by decide +kernel
private theorem r2571G147 : Budget r2571Packed 2571 r2571Den 2352 16 1 := by decide +kernel
private theorem r2571G148 : Budget r2571Packed 2571 r2571Den 2368 16 1 := by decide +kernel
private theorem r2571G149 : Budget r2571Packed 2571 r2571Den 2384 16 2 := by decide +kernel
private theorem r2571G150 : Budget r2571Packed 2571 r2571Den 2400 16 2 := by decide +kernel
private theorem r2571G151 : Budget r2571Packed 2571 r2571Den 2416 16 2 := by decide +kernel
private theorem r2571G152 : Budget r2571Packed 2571 r2571Den 2432 16 2 := by decide +kernel
private theorem r2571G153 : Budget r2571Packed 2571 r2571Den 2448 16 2 := by decide +kernel
private theorem r2571G154 : Budget r2571Packed 2571 r2571Den 2464 16 2 := by decide +kernel
private theorem r2571G155 : Budget r2571Packed 2571 r2571Den 2480 16 6 := by decide +kernel
private theorem r2571G156 : Budget r2571Packed 2571 r2571Den 2496 16 12 := by decide +kernel
private theorem r2571G157 : Budget r2571Packed 2571 r2571Den 2512 16 28 := by decide +kernel
private theorem r2571G158 : Budget r2571Packed 2571 r2571Den 2528 16 77 := by decide +kernel
private theorem r2571G159 : Budget r2571Packed 2571 r2571Den 2544 16 108 := by decide +kernel
private theorem r2571G160 : Budget r2571Packed 2571 r2571Den 2560 16 161 := by decide +kernel
private theorem r2571G161 : Budget r2571Packed 2571 r2571Den 2576 16 3 := by decide +kernel
private theorem r2571G162 : Budget r2571Packed 2571 r2571Den 2592 16 3 := by decide +kernel
private theorem r2571G163 : Budget r2571Packed 2571 r2571Den 2608 16 3 := by decide +kernel
private theorem r2571G164 : Budget r2571Packed 2571 r2571Den 2624 16 2 := by decide +kernel
private theorem r2571G165 : Budget r2571Packed 2571 r2571Den 2640 16 5 := by decide +kernel
private theorem r2571G166 : Budget r2571Packed 2571 r2571Den 2656 16 10 := by decide +kernel
private theorem r2571G167 : Budget r2571Packed 2571 r2571Den 2672 16 6 := by decide +kernel
private theorem r2571G168 : Budget r2571Packed 2571 r2571Den 2688 16 1 := by decide +kernel
private theorem r2571G169 : Budget r2571Packed 2571 r2571Den 2704 4 0 := by decide +kernel
private theorem r2571S2304N32 : Budget r2571Packed 2571 r2571Den 2304 32 2 := @join r2571Packed 2571 r2571Den 2304 16 16 1 1 r2571G144 r2571G145
private theorem r2571S2336N32 : Budget r2571Packed 2571 r2571Den 2336 32 2 := @join r2571Packed 2571 r2571Den 2336 16 16 1 1 r2571G146 r2571G147
private theorem r2571S2368N32 : Budget r2571Packed 2571 r2571Den 2368 32 3 := @join r2571Packed 2571 r2571Den 2368 16 16 1 2 r2571G148 r2571G149
private theorem r2571S2400N32 : Budget r2571Packed 2571 r2571Den 2400 32 4 := @join r2571Packed 2571 r2571Den 2400 16 16 2 2 r2571G150 r2571G151
private theorem r2571S2432N32 : Budget r2571Packed 2571 r2571Den 2432 32 4 := @join r2571Packed 2571 r2571Den 2432 16 16 2 2 r2571G152 r2571G153
private theorem r2571S2464N32 : Budget r2571Packed 2571 r2571Den 2464 32 8 := @join r2571Packed 2571 r2571Den 2464 16 16 2 6 r2571G154 r2571G155
private theorem r2571S2496N32 : Budget r2571Packed 2571 r2571Den 2496 32 40 := @join r2571Packed 2571 r2571Den 2496 16 16 12 28 r2571G156 r2571G157
private theorem r2571S2528N32 : Budget r2571Packed 2571 r2571Den 2528 32 185 := @join r2571Packed 2571 r2571Den 2528 16 16 77 108 r2571G158 r2571G159
private theorem r2571S2560N32 : Budget r2571Packed 2571 r2571Den 2560 32 164 := @join r2571Packed 2571 r2571Den 2560 16 16 161 3 r2571G160 r2571G161
private theorem r2571S2592N32 : Budget r2571Packed 2571 r2571Den 2592 32 6 := @join r2571Packed 2571 r2571Den 2592 16 16 3 3 r2571G162 r2571G163
private theorem r2571S2624N32 : Budget r2571Packed 2571 r2571Den 2624 32 7 := @join r2571Packed 2571 r2571Den 2624 16 16 2 5 r2571G164 r2571G165
private theorem r2571S2656N32 : Budget r2571Packed 2571 r2571Den 2656 32 16 := @join r2571Packed 2571 r2571Den 2656 16 16 10 6 r2571G166 r2571G167
private theorem r2571S2688N20 : Budget r2571Packed 2571 r2571Den 2688 20 1 := @join r2571Packed 2571 r2571Den 2688 16 4 1 0 r2571G168 r2571G169
private theorem r2571S2304N64 : Budget r2571Packed 2571 r2571Den 2304 64 4 := @join r2571Packed 2571 r2571Den 2304 32 32 2 2 r2571S2304N32 r2571S2336N32
private theorem r2571S2368N64 : Budget r2571Packed 2571 r2571Den 2368 64 7 := @join r2571Packed 2571 r2571Den 2368 32 32 3 4 r2571S2368N32 r2571S2400N32
private theorem r2571S2432N64 : Budget r2571Packed 2571 r2571Den 2432 64 12 := @join r2571Packed 2571 r2571Den 2432 32 32 4 8 r2571S2432N32 r2571S2464N32
private theorem r2571S2496N64 : Budget r2571Packed 2571 r2571Den 2496 64 225 := @join r2571Packed 2571 r2571Den 2496 32 32 40 185 r2571S2496N32 r2571S2528N32
private theorem r2571S2560N64 : Budget r2571Packed 2571 r2571Den 2560 64 170 := @join r2571Packed 2571 r2571Den 2560 32 32 164 6 r2571S2560N32 r2571S2592N32
private theorem r2571S2624N64 : Budget r2571Packed 2571 r2571Den 2624 64 23 := @join r2571Packed 2571 r2571Den 2624 32 32 7 16 r2571S2624N32 r2571S2656N32
private theorem r2571S2304N128 : Budget r2571Packed 2571 r2571Den 2304 128 11 := @join r2571Packed 2571 r2571Den 2304 64 64 4 7 r2571S2304N64 r2571S2368N64
private theorem r2571S2432N128 : Budget r2571Packed 2571 r2571Den 2432 128 237 := @join r2571Packed 2571 r2571Den 2432 64 64 12 225 r2571S2432N64 r2571S2496N64
private theorem r2571S2560N128 : Budget r2571Packed 2571 r2571Den 2560 128 193 := @join r2571Packed 2571 r2571Den 2560 64 64 170 23 r2571S2560N64 r2571S2624N64
private theorem r2571S2304N256 : Budget r2571Packed 2571 r2571Den 2304 256 248 := @join r2571Packed 2571 r2571Den 2304 128 128 11 237 r2571S2304N128 r2571S2432N128
private theorem r2571S2560N148 : Budget r2571Packed 2571 r2571Den 2560 148 194 := @join r2571Packed 2571 r2571Den 2560 128 20 193 1 r2571S2560N128 r2571S2688N20
private theorem r2571S2304N404 : Budget r2571Packed 2571 r2571Den 2304 404 442 := @join r2571Packed 2571 r2571Den 2304 256 148 248 194 r2571S2304N256 r2571S2560N148
theorem r2571Part3 : Budget r2571Packed 2571 r2571Den 2304 404 442 := r2571S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
