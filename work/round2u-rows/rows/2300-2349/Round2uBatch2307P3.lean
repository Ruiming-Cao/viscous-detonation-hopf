import Round2uBatch2307Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2307G144 : Budget r2307Packed 2307 r2307Den 2304 16 29 := by decide +kernel
private theorem r2307G145 : Budget r2307Packed 2307 r2307Den 2320 16 10 := by decide +kernel
private theorem r2307G146 : Budget r2307Packed 2307 r2307Den 2336 16 7 := by decide +kernel
private theorem r2307G147 : Budget r2307Packed 2307 r2307Den 2352 16 5 := by decide +kernel
private theorem r2307G148 : Budget r2307Packed 2307 r2307Den 2368 16 4 := by decide +kernel
private theorem r2307G149 : Budget r2307Packed 2307 r2307Den 2384 16 2 := by decide +kernel
private theorem r2307G150 : Budget r2307Packed 2307 r2307Den 2400 16 2 := by decide +kernel
private theorem r2307G151 : Budget r2307Packed 2307 r2307Den 2416 16 2 := by decide +kernel
private theorem r2307G152 : Budget r2307Packed 2307 r2307Den 2432 16 2 := by decide +kernel
private theorem r2307G153 : Budget r2307Packed 2307 r2307Den 2448 16 1 := by decide +kernel
private theorem r2307G154 : Budget r2307Packed 2307 r2307Den 2464 16 1 := by decide +kernel
private theorem r2307G155 : Budget r2307Packed 2307 r2307Den 2480 16 1 := by decide +kernel
private theorem r2307G156 : Budget r2307Packed 2307 r2307Den 2496 16 1 := by decide +kernel
private theorem r2307G157 : Budget r2307Packed 2307 r2307Den 2512 16 1 := by decide +kernel
private theorem r2307G158 : Budget r2307Packed 2307 r2307Den 2528 16 1 := by decide +kernel
private theorem r2307G159 : Budget r2307Packed 2307 r2307Den 2544 16 3 := by decide +kernel
private theorem r2307G160 : Budget r2307Packed 2307 r2307Den 2560 16 3 := by decide +kernel
private theorem r2307G161 : Budget r2307Packed 2307 r2307Den 2576 16 2 := by decide +kernel
private theorem r2307G162 : Budget r2307Packed 2307 r2307Den 2592 16 4 := by decide +kernel
private theorem r2307G163 : Budget r2307Packed 2307 r2307Den 2608 16 5 := by decide +kernel
private theorem r2307G164 : Budget r2307Packed 2307 r2307Den 2624 16 7 := by decide +kernel
private theorem r2307G165 : Budget r2307Packed 2307 r2307Den 2640 16 7 := by decide +kernel
private theorem r2307G166 : Budget r2307Packed 2307 r2307Den 2656 16 12 := by decide +kernel
private theorem r2307G167 : Budget r2307Packed 2307 r2307Den 2672 16 8 := by decide +kernel
private theorem r2307G168 : Budget r2307Packed 2307 r2307Den 2688 16 1 := by decide +kernel
private theorem r2307G169 : Budget r2307Packed 2307 r2307Den 2704 4 0 := by decide +kernel
private theorem r2307S2304N32 : Budget r2307Packed 2307 r2307Den 2304 32 39 := @join r2307Packed 2307 r2307Den 2304 16 16 29 10 r2307G144 r2307G145
private theorem r2307S2336N32 : Budget r2307Packed 2307 r2307Den 2336 32 12 := @join r2307Packed 2307 r2307Den 2336 16 16 7 5 r2307G146 r2307G147
private theorem r2307S2368N32 : Budget r2307Packed 2307 r2307Den 2368 32 6 := @join r2307Packed 2307 r2307Den 2368 16 16 4 2 r2307G148 r2307G149
private theorem r2307S2400N32 : Budget r2307Packed 2307 r2307Den 2400 32 4 := @join r2307Packed 2307 r2307Den 2400 16 16 2 2 r2307G150 r2307G151
private theorem r2307S2432N32 : Budget r2307Packed 2307 r2307Den 2432 32 3 := @join r2307Packed 2307 r2307Den 2432 16 16 2 1 r2307G152 r2307G153
private theorem r2307S2464N32 : Budget r2307Packed 2307 r2307Den 2464 32 2 := @join r2307Packed 2307 r2307Den 2464 16 16 1 1 r2307G154 r2307G155
private theorem r2307S2496N32 : Budget r2307Packed 2307 r2307Den 2496 32 2 := @join r2307Packed 2307 r2307Den 2496 16 16 1 1 r2307G156 r2307G157
private theorem r2307S2528N32 : Budget r2307Packed 2307 r2307Den 2528 32 4 := @join r2307Packed 2307 r2307Den 2528 16 16 1 3 r2307G158 r2307G159
private theorem r2307S2560N32 : Budget r2307Packed 2307 r2307Den 2560 32 5 := @join r2307Packed 2307 r2307Den 2560 16 16 3 2 r2307G160 r2307G161
private theorem r2307S2592N32 : Budget r2307Packed 2307 r2307Den 2592 32 9 := @join r2307Packed 2307 r2307Den 2592 16 16 4 5 r2307G162 r2307G163
private theorem r2307S2624N32 : Budget r2307Packed 2307 r2307Den 2624 32 14 := @join r2307Packed 2307 r2307Den 2624 16 16 7 7 r2307G164 r2307G165
private theorem r2307S2656N32 : Budget r2307Packed 2307 r2307Den 2656 32 20 := @join r2307Packed 2307 r2307Den 2656 16 16 12 8 r2307G166 r2307G167
private theorem r2307S2688N20 : Budget r2307Packed 2307 r2307Den 2688 20 1 := @join r2307Packed 2307 r2307Den 2688 16 4 1 0 r2307G168 r2307G169
private theorem r2307S2304N64 : Budget r2307Packed 2307 r2307Den 2304 64 51 := @join r2307Packed 2307 r2307Den 2304 32 32 39 12 r2307S2304N32 r2307S2336N32
private theorem r2307S2368N64 : Budget r2307Packed 2307 r2307Den 2368 64 10 := @join r2307Packed 2307 r2307Den 2368 32 32 6 4 r2307S2368N32 r2307S2400N32
private theorem r2307S2432N64 : Budget r2307Packed 2307 r2307Den 2432 64 5 := @join r2307Packed 2307 r2307Den 2432 32 32 3 2 r2307S2432N32 r2307S2464N32
private theorem r2307S2496N64 : Budget r2307Packed 2307 r2307Den 2496 64 6 := @join r2307Packed 2307 r2307Den 2496 32 32 2 4 r2307S2496N32 r2307S2528N32
private theorem r2307S2560N64 : Budget r2307Packed 2307 r2307Den 2560 64 14 := @join r2307Packed 2307 r2307Den 2560 32 32 5 9 r2307S2560N32 r2307S2592N32
private theorem r2307S2624N64 : Budget r2307Packed 2307 r2307Den 2624 64 34 := @join r2307Packed 2307 r2307Den 2624 32 32 14 20 r2307S2624N32 r2307S2656N32
private theorem r2307S2304N128 : Budget r2307Packed 2307 r2307Den 2304 128 61 := @join r2307Packed 2307 r2307Den 2304 64 64 51 10 r2307S2304N64 r2307S2368N64
private theorem r2307S2432N128 : Budget r2307Packed 2307 r2307Den 2432 128 11 := @join r2307Packed 2307 r2307Den 2432 64 64 5 6 r2307S2432N64 r2307S2496N64
private theorem r2307S2560N128 : Budget r2307Packed 2307 r2307Den 2560 128 48 := @join r2307Packed 2307 r2307Den 2560 64 64 14 34 r2307S2560N64 r2307S2624N64
private theorem r2307S2304N256 : Budget r2307Packed 2307 r2307Den 2304 256 72 := @join r2307Packed 2307 r2307Den 2304 128 128 61 11 r2307S2304N128 r2307S2432N128
private theorem r2307S2560N148 : Budget r2307Packed 2307 r2307Den 2560 148 49 := @join r2307Packed 2307 r2307Den 2560 128 20 48 1 r2307S2560N128 r2307S2688N20
private theorem r2307S2304N404 : Budget r2307Packed 2307 r2307Den 2304 404 121 := @join r2307Packed 2307 r2307Den 2304 256 148 72 49 r2307S2304N256 r2307S2560N148
theorem r2307Part3 : Budget r2307Packed 2307 r2307Den 2304 404 121 := r2307S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
