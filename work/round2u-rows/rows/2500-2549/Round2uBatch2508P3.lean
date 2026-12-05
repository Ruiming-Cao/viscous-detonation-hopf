import Round2uBatch2508Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2508G144 : Budget r2508Packed 2508 r2508Den 2304 16 1 := by decide +kernel
private theorem r2508G145 : Budget r2508Packed 2508 r2508Den 2320 16 1 := by decide +kernel
private theorem r2508G146 : Budget r2508Packed 2508 r2508Den 2336 16 1 := by decide +kernel
private theorem r2508G147 : Budget r2508Packed 2508 r2508Den 2352 16 1 := by decide +kernel
private theorem r2508G148 : Budget r2508Packed 2508 r2508Den 2368 16 1 := by decide +kernel
private theorem r2508G149 : Budget r2508Packed 2508 r2508Den 2384 16 36 := by decide +kernel
private theorem r2508G150 : Budget r2508Packed 2508 r2508Den 2400 16 27 := by decide +kernel
private theorem r2508G151 : Budget r2508Packed 2508 r2508Den 2416 16 20 := by decide +kernel
private theorem r2508G152 : Budget r2508Packed 2508 r2508Den 2432 16 20 := by decide +kernel
private theorem r2508G153 : Budget r2508Packed 2508 r2508Den 2448 16 23 := by decide +kernel
private theorem r2508G154 : Budget r2508Packed 2508 r2508Den 2464 16 16 := by decide +kernel
private theorem r2508G155 : Budget r2508Packed 2508 r2508Den 2480 16 18 := by decide +kernel
private theorem r2508G156 : Budget r2508Packed 2508 r2508Den 2496 16 19 := by decide +kernel
private theorem r2508G157 : Budget r2508Packed 2508 r2508Den 2512 16 15 := by decide +kernel
private theorem r2508G158 : Budget r2508Packed 2508 r2508Den 2528 16 25 := by decide +kernel
private theorem r2508G159 : Budget r2508Packed 2508 r2508Den 2544 16 32 := by decide +kernel
private theorem r2508G160 : Budget r2508Packed 2508 r2508Den 2560 16 41 := by decide +kernel
private theorem r2508G161 : Budget r2508Packed 2508 r2508Den 2576 16 45 := by decide +kernel
private theorem r2508G162 : Budget r2508Packed 2508 r2508Den 2592 16 54 := by decide +kernel
private theorem r2508G163 : Budget r2508Packed 2508 r2508Den 2608 16 105 := by decide +kernel
private theorem r2508G164 : Budget r2508Packed 2508 r2508Den 2624 16 75 := by decide +kernel
private theorem r2508G165 : Budget r2508Packed 2508 r2508Den 2640 16 93 := by decide +kernel
private theorem r2508G166 : Budget r2508Packed 2508 r2508Den 2656 16 226 := by decide +kernel
private theorem r2508G167 : Budget r2508Packed 2508 r2508Den 2672 16 135 := by decide +kernel
private theorem r2508G168 : Budget r2508Packed 2508 r2508Den 2688 16 4 := by decide +kernel
private theorem r2508G169 : Budget r2508Packed 2508 r2508Den 2704 4 0 := by decide +kernel
private theorem r2508S2304N32 : Budget r2508Packed 2508 r2508Den 2304 32 2 := @join r2508Packed 2508 r2508Den 2304 16 16 1 1 r2508G144 r2508G145
private theorem r2508S2336N32 : Budget r2508Packed 2508 r2508Den 2336 32 2 := @join r2508Packed 2508 r2508Den 2336 16 16 1 1 r2508G146 r2508G147
private theorem r2508S2368N32 : Budget r2508Packed 2508 r2508Den 2368 32 37 := @join r2508Packed 2508 r2508Den 2368 16 16 1 36 r2508G148 r2508G149
private theorem r2508S2400N32 : Budget r2508Packed 2508 r2508Den 2400 32 47 := @join r2508Packed 2508 r2508Den 2400 16 16 27 20 r2508G150 r2508G151
private theorem r2508S2432N32 : Budget r2508Packed 2508 r2508Den 2432 32 43 := @join r2508Packed 2508 r2508Den 2432 16 16 20 23 r2508G152 r2508G153
private theorem r2508S2464N32 : Budget r2508Packed 2508 r2508Den 2464 32 34 := @join r2508Packed 2508 r2508Den 2464 16 16 16 18 r2508G154 r2508G155
private theorem r2508S2496N32 : Budget r2508Packed 2508 r2508Den 2496 32 34 := @join r2508Packed 2508 r2508Den 2496 16 16 19 15 r2508G156 r2508G157
private theorem r2508S2528N32 : Budget r2508Packed 2508 r2508Den 2528 32 57 := @join r2508Packed 2508 r2508Den 2528 16 16 25 32 r2508G158 r2508G159
private theorem r2508S2560N32 : Budget r2508Packed 2508 r2508Den 2560 32 86 := @join r2508Packed 2508 r2508Den 2560 16 16 41 45 r2508G160 r2508G161
private theorem r2508S2592N32 : Budget r2508Packed 2508 r2508Den 2592 32 159 := @join r2508Packed 2508 r2508Den 2592 16 16 54 105 r2508G162 r2508G163
private theorem r2508S2624N32 : Budget r2508Packed 2508 r2508Den 2624 32 168 := @join r2508Packed 2508 r2508Den 2624 16 16 75 93 r2508G164 r2508G165
private theorem r2508S2656N32 : Budget r2508Packed 2508 r2508Den 2656 32 361 := @join r2508Packed 2508 r2508Den 2656 16 16 226 135 r2508G166 r2508G167
private theorem r2508S2688N20 : Budget r2508Packed 2508 r2508Den 2688 20 4 := @join r2508Packed 2508 r2508Den 2688 16 4 4 0 r2508G168 r2508G169
private theorem r2508S2304N64 : Budget r2508Packed 2508 r2508Den 2304 64 4 := @join r2508Packed 2508 r2508Den 2304 32 32 2 2 r2508S2304N32 r2508S2336N32
private theorem r2508S2368N64 : Budget r2508Packed 2508 r2508Den 2368 64 84 := @join r2508Packed 2508 r2508Den 2368 32 32 37 47 r2508S2368N32 r2508S2400N32
private theorem r2508S2432N64 : Budget r2508Packed 2508 r2508Den 2432 64 77 := @join r2508Packed 2508 r2508Den 2432 32 32 43 34 r2508S2432N32 r2508S2464N32
private theorem r2508S2496N64 : Budget r2508Packed 2508 r2508Den 2496 64 91 := @join r2508Packed 2508 r2508Den 2496 32 32 34 57 r2508S2496N32 r2508S2528N32
private theorem r2508S2560N64 : Budget r2508Packed 2508 r2508Den 2560 64 245 := @join r2508Packed 2508 r2508Den 2560 32 32 86 159 r2508S2560N32 r2508S2592N32
private theorem r2508S2624N64 : Budget r2508Packed 2508 r2508Den 2624 64 529 := @join r2508Packed 2508 r2508Den 2624 32 32 168 361 r2508S2624N32 r2508S2656N32
private theorem r2508S2304N128 : Budget r2508Packed 2508 r2508Den 2304 128 88 := @join r2508Packed 2508 r2508Den 2304 64 64 4 84 r2508S2304N64 r2508S2368N64
private theorem r2508S2432N128 : Budget r2508Packed 2508 r2508Den 2432 128 168 := @join r2508Packed 2508 r2508Den 2432 64 64 77 91 r2508S2432N64 r2508S2496N64
private theorem r2508S2560N128 : Budget r2508Packed 2508 r2508Den 2560 128 774 := @join r2508Packed 2508 r2508Den 2560 64 64 245 529 r2508S2560N64 r2508S2624N64
private theorem r2508S2304N256 : Budget r2508Packed 2508 r2508Den 2304 256 256 := @join r2508Packed 2508 r2508Den 2304 128 128 88 168 r2508S2304N128 r2508S2432N128
private theorem r2508S2560N148 : Budget r2508Packed 2508 r2508Den 2560 148 778 := @join r2508Packed 2508 r2508Den 2560 128 20 774 4 r2508S2560N128 r2508S2688N20
private theorem r2508S2304N404 : Budget r2508Packed 2508 r2508Den 2304 404 1034 := @join r2508Packed 2508 r2508Den 2304 256 148 256 778 r2508S2304N256 r2508S2560N148
theorem r2508Part3 : Budget r2508Packed 2508 r2508Den 2304 404 1034 := r2508S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
