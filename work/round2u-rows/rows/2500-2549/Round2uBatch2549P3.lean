import Round2uBatch2549Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2549G144 : Budget r2549Packed 2549 r2549Den 2304 16 1 := by decide +kernel
private theorem r2549G145 : Budget r2549Packed 2549 r2549Den 2320 16 1 := by decide +kernel
private theorem r2549G146 : Budget r2549Packed 2549 r2549Den 2336 16 1 := by decide +kernel
private theorem r2549G147 : Budget r2549Packed 2549 r2549Den 2352 16 1 := by decide +kernel
private theorem r2549G148 : Budget r2549Packed 2549 r2549Den 2368 16 3 := by decide +kernel
private theorem r2549G149 : Budget r2549Packed 2549 r2549Den 2384 16 123 := by decide +kernel
private theorem r2549G150 : Budget r2549Packed 2549 r2549Den 2400 16 52 := by decide +kernel
private theorem r2549G151 : Budget r2549Packed 2549 r2549Den 2416 16 93 := by decide +kernel
private theorem r2549G152 : Budget r2549Packed 2549 r2549Den 2432 16 70 := by decide +kernel
private theorem r2549G153 : Budget r2549Packed 2549 r2549Den 2448 16 60 := by decide +kernel
private theorem r2549G154 : Budget r2549Packed 2549 r2549Den 2464 16 46 := by decide +kernel
private theorem r2549G155 : Budget r2549Packed 2549 r2549Den 2480 16 67 := by decide +kernel
private theorem r2549G156 : Budget r2549Packed 2549 r2549Den 2496 16 48 := by decide +kernel
private theorem r2549G157 : Budget r2549Packed 2549 r2549Den 2512 16 34 := by decide +kernel
private theorem r2549G158 : Budget r2549Packed 2549 r2549Den 2528 16 85 := by decide +kernel
private theorem r2549G159 : Budget r2549Packed 2549 r2549Den 2544 16 49 := by decide +kernel
private theorem r2549G160 : Budget r2549Packed 2549 r2549Den 2560 16 77 := by decide +kernel
private theorem r2549G161 : Budget r2549Packed 2549 r2549Den 2576 16 176 := by decide +kernel
private theorem r2549G162 : Budget r2549Packed 2549 r2549Den 2592 16 123 := by decide +kernel
private theorem r2549G163 : Budget r2549Packed 2549 r2549Den 2608 16 241 := by decide +kernel
private theorem r2549G164 : Budget r2549Packed 2549 r2549Den 2624 16 458 := by decide +kernel
private theorem r2549G165 : Budget r2549Packed 2549 r2549Den 2640 16 673 := by decide +kernel
private theorem r2549G166 : Budget r2549Packed 2549 r2549Den 2656 16 488 := by decide +kernel
private theorem r2549G167 : Budget r2549Packed 2549 r2549Den 2672 16 451 := by decide +kernel
private theorem r2549G168 : Budget r2549Packed 2549 r2549Den 2688 16 10 := by decide +kernel
private theorem r2549G169 : Budget r2549Packed 2549 r2549Den 2704 4 0 := by decide +kernel
private theorem r2549S2304N32 : Budget r2549Packed 2549 r2549Den 2304 32 2 := @join r2549Packed 2549 r2549Den 2304 16 16 1 1 r2549G144 r2549G145
private theorem r2549S2336N32 : Budget r2549Packed 2549 r2549Den 2336 32 2 := @join r2549Packed 2549 r2549Den 2336 16 16 1 1 r2549G146 r2549G147
private theorem r2549S2368N32 : Budget r2549Packed 2549 r2549Den 2368 32 126 := @join r2549Packed 2549 r2549Den 2368 16 16 3 123 r2549G148 r2549G149
private theorem r2549S2400N32 : Budget r2549Packed 2549 r2549Den 2400 32 145 := @join r2549Packed 2549 r2549Den 2400 16 16 52 93 r2549G150 r2549G151
private theorem r2549S2432N32 : Budget r2549Packed 2549 r2549Den 2432 32 130 := @join r2549Packed 2549 r2549Den 2432 16 16 70 60 r2549G152 r2549G153
private theorem r2549S2464N32 : Budget r2549Packed 2549 r2549Den 2464 32 113 := @join r2549Packed 2549 r2549Den 2464 16 16 46 67 r2549G154 r2549G155
private theorem r2549S2496N32 : Budget r2549Packed 2549 r2549Den 2496 32 82 := @join r2549Packed 2549 r2549Den 2496 16 16 48 34 r2549G156 r2549G157
private theorem r2549S2528N32 : Budget r2549Packed 2549 r2549Den 2528 32 134 := @join r2549Packed 2549 r2549Den 2528 16 16 85 49 r2549G158 r2549G159
private theorem r2549S2560N32 : Budget r2549Packed 2549 r2549Den 2560 32 253 := @join r2549Packed 2549 r2549Den 2560 16 16 77 176 r2549G160 r2549G161
private theorem r2549S2592N32 : Budget r2549Packed 2549 r2549Den 2592 32 364 := @join r2549Packed 2549 r2549Den 2592 16 16 123 241 r2549G162 r2549G163
private theorem r2549S2624N32 : Budget r2549Packed 2549 r2549Den 2624 32 1131 := @join r2549Packed 2549 r2549Den 2624 16 16 458 673 r2549G164 r2549G165
private theorem r2549S2656N32 : Budget r2549Packed 2549 r2549Den 2656 32 939 := @join r2549Packed 2549 r2549Den 2656 16 16 488 451 r2549G166 r2549G167
private theorem r2549S2688N20 : Budget r2549Packed 2549 r2549Den 2688 20 10 := @join r2549Packed 2549 r2549Den 2688 16 4 10 0 r2549G168 r2549G169
private theorem r2549S2304N64 : Budget r2549Packed 2549 r2549Den 2304 64 4 := @join r2549Packed 2549 r2549Den 2304 32 32 2 2 r2549S2304N32 r2549S2336N32
private theorem r2549S2368N64 : Budget r2549Packed 2549 r2549Den 2368 64 271 := @join r2549Packed 2549 r2549Den 2368 32 32 126 145 r2549S2368N32 r2549S2400N32
private theorem r2549S2432N64 : Budget r2549Packed 2549 r2549Den 2432 64 243 := @join r2549Packed 2549 r2549Den 2432 32 32 130 113 r2549S2432N32 r2549S2464N32
private theorem r2549S2496N64 : Budget r2549Packed 2549 r2549Den 2496 64 216 := @join r2549Packed 2549 r2549Den 2496 32 32 82 134 r2549S2496N32 r2549S2528N32
private theorem r2549S2560N64 : Budget r2549Packed 2549 r2549Den 2560 64 617 := @join r2549Packed 2549 r2549Den 2560 32 32 253 364 r2549S2560N32 r2549S2592N32
private theorem r2549S2624N64 : Budget r2549Packed 2549 r2549Den 2624 64 2070 := @join r2549Packed 2549 r2549Den 2624 32 32 1131 939 r2549S2624N32 r2549S2656N32
private theorem r2549S2304N128 : Budget r2549Packed 2549 r2549Den 2304 128 275 := @join r2549Packed 2549 r2549Den 2304 64 64 4 271 r2549S2304N64 r2549S2368N64
private theorem r2549S2432N128 : Budget r2549Packed 2549 r2549Den 2432 128 459 := @join r2549Packed 2549 r2549Den 2432 64 64 243 216 r2549S2432N64 r2549S2496N64
private theorem r2549S2560N128 : Budget r2549Packed 2549 r2549Den 2560 128 2687 := @join r2549Packed 2549 r2549Den 2560 64 64 617 2070 r2549S2560N64 r2549S2624N64
private theorem r2549S2304N256 : Budget r2549Packed 2549 r2549Den 2304 256 734 := @join r2549Packed 2549 r2549Den 2304 128 128 275 459 r2549S2304N128 r2549S2432N128
private theorem r2549S2560N148 : Budget r2549Packed 2549 r2549Den 2560 148 2697 := @join r2549Packed 2549 r2549Den 2560 128 20 2687 10 r2549S2560N128 r2549S2688N20
private theorem r2549S2304N404 : Budget r2549Packed 2549 r2549Den 2304 404 3431 := @join r2549Packed 2549 r2549Den 2304 256 148 734 2697 r2549S2304N256 r2549S2560N148
theorem r2549Part3 : Budget r2549Packed 2549 r2549Den 2304 404 3431 := r2549S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
