import Round2uBatch2616Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2616G144 : Budget r2616Packed 2616 r2616Den 2304 16 1 := by decide +kernel
private theorem r2616G145 : Budget r2616Packed 2616 r2616Den 2320 16 1 := by decide +kernel
private theorem r2616G146 : Budget r2616Packed 2616 r2616Den 2336 16 1 := by decide +kernel
private theorem r2616G147 : Budget r2616Packed 2616 r2616Den 2352 16 1 := by decide +kernel
private theorem r2616G148 : Budget r2616Packed 2616 r2616Den 2368 16 1 := by decide +kernel
private theorem r2616G149 : Budget r2616Packed 2616 r2616Den 2384 16 25 := by decide +kernel
private theorem r2616G150 : Budget r2616Packed 2616 r2616Den 2400 16 9 := by decide +kernel
private theorem r2616G151 : Budget r2616Packed 2616 r2616Den 2416 16 13 := by decide +kernel
private theorem r2616G152 : Budget r2616Packed 2616 r2616Den 2432 16 12 := by decide +kernel
private theorem r2616G153 : Budget r2616Packed 2616 r2616Den 2448 16 10 := by decide +kernel
private theorem r2616G154 : Budget r2616Packed 2616 r2616Den 2464 16 4 := by decide +kernel
private theorem r2616G155 : Budget r2616Packed 2616 r2616Den 2480 16 6 := by decide +kernel
private theorem r2616G156 : Budget r2616Packed 2616 r2616Den 2496 16 8 := by decide +kernel
private theorem r2616G157 : Budget r2616Packed 2616 r2616Den 2512 16 11 := by decide +kernel
private theorem r2616G158 : Budget r2616Packed 2616 r2616Den 2528 16 10 := by decide +kernel
private theorem r2616G159 : Budget r2616Packed 2616 r2616Den 2544 16 13 := by decide +kernel
private theorem r2616G160 : Budget r2616Packed 2616 r2616Den 2560 16 28 := by decide +kernel
private theorem r2616G161 : Budget r2616Packed 2616 r2616Den 2576 16 17 := by decide +kernel
private theorem r2616G162 : Budget r2616Packed 2616 r2616Den 2592 16 21 := by decide +kernel
private theorem r2616G163 : Budget r2616Packed 2616 r2616Den 2608 16 39 := by decide +kernel
private theorem r2616G164 : Budget r2616Packed 2616 r2616Den 2624 16 11 := by decide +kernel
private theorem r2616G165 : Budget r2616Packed 2616 r2616Den 2640 16 41 := by decide +kernel
private theorem r2616G166 : Budget r2616Packed 2616 r2616Den 2656 16 49 := by decide +kernel
private theorem r2616G167 : Budget r2616Packed 2616 r2616Den 2672 16 45 := by decide +kernel
private theorem r2616G168 : Budget r2616Packed 2616 r2616Den 2688 16 2 := by decide +kernel
private theorem r2616G169 : Budget r2616Packed 2616 r2616Den 2704 4 0 := by decide +kernel
private theorem r2616S2304N32 : Budget r2616Packed 2616 r2616Den 2304 32 2 := @join r2616Packed 2616 r2616Den 2304 16 16 1 1 r2616G144 r2616G145
private theorem r2616S2336N32 : Budget r2616Packed 2616 r2616Den 2336 32 2 := @join r2616Packed 2616 r2616Den 2336 16 16 1 1 r2616G146 r2616G147
private theorem r2616S2368N32 : Budget r2616Packed 2616 r2616Den 2368 32 26 := @join r2616Packed 2616 r2616Den 2368 16 16 1 25 r2616G148 r2616G149
private theorem r2616S2400N32 : Budget r2616Packed 2616 r2616Den 2400 32 22 := @join r2616Packed 2616 r2616Den 2400 16 16 9 13 r2616G150 r2616G151
private theorem r2616S2432N32 : Budget r2616Packed 2616 r2616Den 2432 32 22 := @join r2616Packed 2616 r2616Den 2432 16 16 12 10 r2616G152 r2616G153
private theorem r2616S2464N32 : Budget r2616Packed 2616 r2616Den 2464 32 10 := @join r2616Packed 2616 r2616Den 2464 16 16 4 6 r2616G154 r2616G155
private theorem r2616S2496N32 : Budget r2616Packed 2616 r2616Den 2496 32 19 := @join r2616Packed 2616 r2616Den 2496 16 16 8 11 r2616G156 r2616G157
private theorem r2616S2528N32 : Budget r2616Packed 2616 r2616Den 2528 32 23 := @join r2616Packed 2616 r2616Den 2528 16 16 10 13 r2616G158 r2616G159
private theorem r2616S2560N32 : Budget r2616Packed 2616 r2616Den 2560 32 45 := @join r2616Packed 2616 r2616Den 2560 16 16 28 17 r2616G160 r2616G161
private theorem r2616S2592N32 : Budget r2616Packed 2616 r2616Den 2592 32 60 := @join r2616Packed 2616 r2616Den 2592 16 16 21 39 r2616G162 r2616G163
private theorem r2616S2624N32 : Budget r2616Packed 2616 r2616Den 2624 32 52 := @join r2616Packed 2616 r2616Den 2624 16 16 11 41 r2616G164 r2616G165
private theorem r2616S2656N32 : Budget r2616Packed 2616 r2616Den 2656 32 94 := @join r2616Packed 2616 r2616Den 2656 16 16 49 45 r2616G166 r2616G167
private theorem r2616S2688N20 : Budget r2616Packed 2616 r2616Den 2688 20 2 := @join r2616Packed 2616 r2616Den 2688 16 4 2 0 r2616G168 r2616G169
private theorem r2616S2304N64 : Budget r2616Packed 2616 r2616Den 2304 64 4 := @join r2616Packed 2616 r2616Den 2304 32 32 2 2 r2616S2304N32 r2616S2336N32
private theorem r2616S2368N64 : Budget r2616Packed 2616 r2616Den 2368 64 48 := @join r2616Packed 2616 r2616Den 2368 32 32 26 22 r2616S2368N32 r2616S2400N32
private theorem r2616S2432N64 : Budget r2616Packed 2616 r2616Den 2432 64 32 := @join r2616Packed 2616 r2616Den 2432 32 32 22 10 r2616S2432N32 r2616S2464N32
private theorem r2616S2496N64 : Budget r2616Packed 2616 r2616Den 2496 64 42 := @join r2616Packed 2616 r2616Den 2496 32 32 19 23 r2616S2496N32 r2616S2528N32
private theorem r2616S2560N64 : Budget r2616Packed 2616 r2616Den 2560 64 105 := @join r2616Packed 2616 r2616Den 2560 32 32 45 60 r2616S2560N32 r2616S2592N32
private theorem r2616S2624N64 : Budget r2616Packed 2616 r2616Den 2624 64 146 := @join r2616Packed 2616 r2616Den 2624 32 32 52 94 r2616S2624N32 r2616S2656N32
private theorem r2616S2304N128 : Budget r2616Packed 2616 r2616Den 2304 128 52 := @join r2616Packed 2616 r2616Den 2304 64 64 4 48 r2616S2304N64 r2616S2368N64
private theorem r2616S2432N128 : Budget r2616Packed 2616 r2616Den 2432 128 74 := @join r2616Packed 2616 r2616Den 2432 64 64 32 42 r2616S2432N64 r2616S2496N64
private theorem r2616S2560N128 : Budget r2616Packed 2616 r2616Den 2560 128 251 := @join r2616Packed 2616 r2616Den 2560 64 64 105 146 r2616S2560N64 r2616S2624N64
private theorem r2616S2304N256 : Budget r2616Packed 2616 r2616Den 2304 256 126 := @join r2616Packed 2616 r2616Den 2304 128 128 52 74 r2616S2304N128 r2616S2432N128
private theorem r2616S2560N148 : Budget r2616Packed 2616 r2616Den 2560 148 253 := @join r2616Packed 2616 r2616Den 2560 128 20 251 2 r2616S2560N128 r2616S2688N20
private theorem r2616S2304N404 : Budget r2616Packed 2616 r2616Den 2304 404 379 := @join r2616Packed 2616 r2616Den 2304 256 148 126 253 r2616S2304N256 r2616S2560N148
theorem r2616Part3 : Budget r2616Packed 2616 r2616Den 2304 404 379 := r2616S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
