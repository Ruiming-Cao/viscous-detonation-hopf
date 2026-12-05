import Round2uBatch2612Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2612G144 : Budget r2612Packed 2612 r2612Den 2304 16 1 := by decide +kernel
private theorem r2612G145 : Budget r2612Packed 2612 r2612Den 2320 16 1 := by decide +kernel
private theorem r2612G146 : Budget r2612Packed 2612 r2612Den 2336 16 1 := by decide +kernel
private theorem r2612G147 : Budget r2612Packed 2612 r2612Den 2352 16 1 := by decide +kernel
private theorem r2612G148 : Budget r2612Packed 2612 r2612Den 2368 16 1 := by decide +kernel
private theorem r2612G149 : Budget r2612Packed 2612 r2612Den 2384 16 20 := by decide +kernel
private theorem r2612G150 : Budget r2612Packed 2612 r2612Den 2400 16 9 := by decide +kernel
private theorem r2612G151 : Budget r2612Packed 2612 r2612Den 2416 16 11 := by decide +kernel
private theorem r2612G152 : Budget r2612Packed 2612 r2612Den 2432 16 7 := by decide +kernel
private theorem r2612G153 : Budget r2612Packed 2612 r2612Den 2448 16 8 := by decide +kernel
private theorem r2612G154 : Budget r2612Packed 2612 r2612Den 2464 16 6 := by decide +kernel
private theorem r2612G155 : Budget r2612Packed 2612 r2612Den 2480 16 6 := by decide +kernel
private theorem r2612G156 : Budget r2612Packed 2612 r2612Den 2496 16 11 := by decide +kernel
private theorem r2612G157 : Budget r2612Packed 2612 r2612Den 2512 16 15 := by decide +kernel
private theorem r2612G158 : Budget r2612Packed 2612 r2612Den 2528 16 8 := by decide +kernel
private theorem r2612G159 : Budget r2612Packed 2612 r2612Den 2544 16 17 := by decide +kernel
private theorem r2612G160 : Budget r2612Packed 2612 r2612Den 2560 16 27 := by decide +kernel
private theorem r2612G161 : Budget r2612Packed 2612 r2612Den 2576 16 37 := by decide +kernel
private theorem r2612G162 : Budget r2612Packed 2612 r2612Den 2592 16 19 := by decide +kernel
private theorem r2612G163 : Budget r2612Packed 2612 r2612Den 2608 16 50 := by decide +kernel
private theorem r2612G164 : Budget r2612Packed 2612 r2612Den 2624 16 59 := by decide +kernel
private theorem r2612G165 : Budget r2612Packed 2612 r2612Den 2640 16 30 := by decide +kernel
private theorem r2612G166 : Budget r2612Packed 2612 r2612Den 2656 16 60 := by decide +kernel
private theorem r2612G167 : Budget r2612Packed 2612 r2612Den 2672 16 64 := by decide +kernel
private theorem r2612G168 : Budget r2612Packed 2612 r2612Den 2688 16 3 := by decide +kernel
private theorem r2612G169 : Budget r2612Packed 2612 r2612Den 2704 4 0 := by decide +kernel
private theorem r2612S2304N32 : Budget r2612Packed 2612 r2612Den 2304 32 2 := @join r2612Packed 2612 r2612Den 2304 16 16 1 1 r2612G144 r2612G145
private theorem r2612S2336N32 : Budget r2612Packed 2612 r2612Den 2336 32 2 := @join r2612Packed 2612 r2612Den 2336 16 16 1 1 r2612G146 r2612G147
private theorem r2612S2368N32 : Budget r2612Packed 2612 r2612Den 2368 32 21 := @join r2612Packed 2612 r2612Den 2368 16 16 1 20 r2612G148 r2612G149
private theorem r2612S2400N32 : Budget r2612Packed 2612 r2612Den 2400 32 20 := @join r2612Packed 2612 r2612Den 2400 16 16 9 11 r2612G150 r2612G151
private theorem r2612S2432N32 : Budget r2612Packed 2612 r2612Den 2432 32 15 := @join r2612Packed 2612 r2612Den 2432 16 16 7 8 r2612G152 r2612G153
private theorem r2612S2464N32 : Budget r2612Packed 2612 r2612Den 2464 32 12 := @join r2612Packed 2612 r2612Den 2464 16 16 6 6 r2612G154 r2612G155
private theorem r2612S2496N32 : Budget r2612Packed 2612 r2612Den 2496 32 26 := @join r2612Packed 2612 r2612Den 2496 16 16 11 15 r2612G156 r2612G157
private theorem r2612S2528N32 : Budget r2612Packed 2612 r2612Den 2528 32 25 := @join r2612Packed 2612 r2612Den 2528 16 16 8 17 r2612G158 r2612G159
private theorem r2612S2560N32 : Budget r2612Packed 2612 r2612Den 2560 32 64 := @join r2612Packed 2612 r2612Den 2560 16 16 27 37 r2612G160 r2612G161
private theorem r2612S2592N32 : Budget r2612Packed 2612 r2612Den 2592 32 69 := @join r2612Packed 2612 r2612Den 2592 16 16 19 50 r2612G162 r2612G163
private theorem r2612S2624N32 : Budget r2612Packed 2612 r2612Den 2624 32 89 := @join r2612Packed 2612 r2612Den 2624 16 16 59 30 r2612G164 r2612G165
private theorem r2612S2656N32 : Budget r2612Packed 2612 r2612Den 2656 32 124 := @join r2612Packed 2612 r2612Den 2656 16 16 60 64 r2612G166 r2612G167
private theorem r2612S2688N20 : Budget r2612Packed 2612 r2612Den 2688 20 3 := @join r2612Packed 2612 r2612Den 2688 16 4 3 0 r2612G168 r2612G169
private theorem r2612S2304N64 : Budget r2612Packed 2612 r2612Den 2304 64 4 := @join r2612Packed 2612 r2612Den 2304 32 32 2 2 r2612S2304N32 r2612S2336N32
private theorem r2612S2368N64 : Budget r2612Packed 2612 r2612Den 2368 64 41 := @join r2612Packed 2612 r2612Den 2368 32 32 21 20 r2612S2368N32 r2612S2400N32
private theorem r2612S2432N64 : Budget r2612Packed 2612 r2612Den 2432 64 27 := @join r2612Packed 2612 r2612Den 2432 32 32 15 12 r2612S2432N32 r2612S2464N32
private theorem r2612S2496N64 : Budget r2612Packed 2612 r2612Den 2496 64 51 := @join r2612Packed 2612 r2612Den 2496 32 32 26 25 r2612S2496N32 r2612S2528N32
private theorem r2612S2560N64 : Budget r2612Packed 2612 r2612Den 2560 64 133 := @join r2612Packed 2612 r2612Den 2560 32 32 64 69 r2612S2560N32 r2612S2592N32
private theorem r2612S2624N64 : Budget r2612Packed 2612 r2612Den 2624 64 213 := @join r2612Packed 2612 r2612Den 2624 32 32 89 124 r2612S2624N32 r2612S2656N32
private theorem r2612S2304N128 : Budget r2612Packed 2612 r2612Den 2304 128 45 := @join r2612Packed 2612 r2612Den 2304 64 64 4 41 r2612S2304N64 r2612S2368N64
private theorem r2612S2432N128 : Budget r2612Packed 2612 r2612Den 2432 128 78 := @join r2612Packed 2612 r2612Den 2432 64 64 27 51 r2612S2432N64 r2612S2496N64
private theorem r2612S2560N128 : Budget r2612Packed 2612 r2612Den 2560 128 346 := @join r2612Packed 2612 r2612Den 2560 64 64 133 213 r2612S2560N64 r2612S2624N64
private theorem r2612S2304N256 : Budget r2612Packed 2612 r2612Den 2304 256 123 := @join r2612Packed 2612 r2612Den 2304 128 128 45 78 r2612S2304N128 r2612S2432N128
private theorem r2612S2560N148 : Budget r2612Packed 2612 r2612Den 2560 148 349 := @join r2612Packed 2612 r2612Den 2560 128 20 346 3 r2612S2560N128 r2612S2688N20
private theorem r2612S2304N404 : Budget r2612Packed 2612 r2612Den 2304 404 472 := @join r2612Packed 2612 r2612Den 2304 256 148 123 349 r2612S2304N256 r2612S2560N148
theorem r2612Part3 : Budget r2612Packed 2612 r2612Den 2304 404 472 := r2612S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
