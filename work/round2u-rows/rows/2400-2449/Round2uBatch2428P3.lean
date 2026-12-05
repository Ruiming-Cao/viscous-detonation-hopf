import Round2uBatch2428Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2428G144 : Budget r2428Packed 2428 r2428Den 2304 16 1 := by decide +kernel
private theorem r2428G145 : Budget r2428Packed 2428 r2428Den 2320 16 1 := by decide +kernel
private theorem r2428G146 : Budget r2428Packed 2428 r2428Den 2336 16 1 := by decide +kernel
private theorem r2428G147 : Budget r2428Packed 2428 r2428Den 2352 16 1 := by decide +kernel
private theorem r2428G148 : Budget r2428Packed 2428 r2428Den 2368 16 1 := by decide +kernel
private theorem r2428G149 : Budget r2428Packed 2428 r2428Den 2384 16 24 := by decide +kernel
private theorem r2428G150 : Budget r2428Packed 2428 r2428Den 2400 16 23 := by decide +kernel
private theorem r2428G151 : Budget r2428Packed 2428 r2428Den 2416 16 19 := by decide +kernel
private theorem r2428G152 : Budget r2428Packed 2428 r2428Den 2432 16 12 := by decide +kernel
private theorem r2428G153 : Budget r2428Packed 2428 r2428Den 2448 16 15 := by decide +kernel
private theorem r2428G154 : Budget r2428Packed 2428 r2428Den 2464 16 10 := by decide +kernel
private theorem r2428G155 : Budget r2428Packed 2428 r2428Den 2480 16 11 := by decide +kernel
private theorem r2428G156 : Budget r2428Packed 2428 r2428Den 2496 16 19 := by decide +kernel
private theorem r2428G157 : Budget r2428Packed 2428 r2428Den 2512 16 10 := by decide +kernel
private theorem r2428G158 : Budget r2428Packed 2428 r2428Den 2528 16 22 := by decide +kernel
private theorem r2428G159 : Budget r2428Packed 2428 r2428Den 2544 16 27 := by decide +kernel
private theorem r2428G160 : Budget r2428Packed 2428 r2428Den 2560 16 35 := by decide +kernel
private theorem r2428G161 : Budget r2428Packed 2428 r2428Den 2576 16 45 := by decide +kernel
private theorem r2428G162 : Budget r2428Packed 2428 r2428Den 2592 16 38 := by decide +kernel
private theorem r2428G163 : Budget r2428Packed 2428 r2428Den 2608 16 39 := by decide +kernel
private theorem r2428G164 : Budget r2428Packed 2428 r2428Den 2624 16 59 := by decide +kernel
private theorem r2428G165 : Budget r2428Packed 2428 r2428Den 2640 16 159 := by decide +kernel
private theorem r2428G166 : Budget r2428Packed 2428 r2428Den 2656 16 133 := by decide +kernel
private theorem r2428G167 : Budget r2428Packed 2428 r2428Den 2672 16 130 := by decide +kernel
private theorem r2428G168 : Budget r2428Packed 2428 r2428Den 2688 16 4 := by decide +kernel
private theorem r2428G169 : Budget r2428Packed 2428 r2428Den 2704 4 0 := by decide +kernel
private theorem r2428S2304N32 : Budget r2428Packed 2428 r2428Den 2304 32 2 := @join r2428Packed 2428 r2428Den 2304 16 16 1 1 r2428G144 r2428G145
private theorem r2428S2336N32 : Budget r2428Packed 2428 r2428Den 2336 32 2 := @join r2428Packed 2428 r2428Den 2336 16 16 1 1 r2428G146 r2428G147
private theorem r2428S2368N32 : Budget r2428Packed 2428 r2428Den 2368 32 25 := @join r2428Packed 2428 r2428Den 2368 16 16 1 24 r2428G148 r2428G149
private theorem r2428S2400N32 : Budget r2428Packed 2428 r2428Den 2400 32 42 := @join r2428Packed 2428 r2428Den 2400 16 16 23 19 r2428G150 r2428G151
private theorem r2428S2432N32 : Budget r2428Packed 2428 r2428Den 2432 32 27 := @join r2428Packed 2428 r2428Den 2432 16 16 12 15 r2428G152 r2428G153
private theorem r2428S2464N32 : Budget r2428Packed 2428 r2428Den 2464 32 21 := @join r2428Packed 2428 r2428Den 2464 16 16 10 11 r2428G154 r2428G155
private theorem r2428S2496N32 : Budget r2428Packed 2428 r2428Den 2496 32 29 := @join r2428Packed 2428 r2428Den 2496 16 16 19 10 r2428G156 r2428G157
private theorem r2428S2528N32 : Budget r2428Packed 2428 r2428Den 2528 32 49 := @join r2428Packed 2428 r2428Den 2528 16 16 22 27 r2428G158 r2428G159
private theorem r2428S2560N32 : Budget r2428Packed 2428 r2428Den 2560 32 80 := @join r2428Packed 2428 r2428Den 2560 16 16 35 45 r2428G160 r2428G161
private theorem r2428S2592N32 : Budget r2428Packed 2428 r2428Den 2592 32 77 := @join r2428Packed 2428 r2428Den 2592 16 16 38 39 r2428G162 r2428G163
private theorem r2428S2624N32 : Budget r2428Packed 2428 r2428Den 2624 32 218 := @join r2428Packed 2428 r2428Den 2624 16 16 59 159 r2428G164 r2428G165
private theorem r2428S2656N32 : Budget r2428Packed 2428 r2428Den 2656 32 263 := @join r2428Packed 2428 r2428Den 2656 16 16 133 130 r2428G166 r2428G167
private theorem r2428S2688N20 : Budget r2428Packed 2428 r2428Den 2688 20 4 := @join r2428Packed 2428 r2428Den 2688 16 4 4 0 r2428G168 r2428G169
private theorem r2428S2304N64 : Budget r2428Packed 2428 r2428Den 2304 64 4 := @join r2428Packed 2428 r2428Den 2304 32 32 2 2 r2428S2304N32 r2428S2336N32
private theorem r2428S2368N64 : Budget r2428Packed 2428 r2428Den 2368 64 67 := @join r2428Packed 2428 r2428Den 2368 32 32 25 42 r2428S2368N32 r2428S2400N32
private theorem r2428S2432N64 : Budget r2428Packed 2428 r2428Den 2432 64 48 := @join r2428Packed 2428 r2428Den 2432 32 32 27 21 r2428S2432N32 r2428S2464N32
private theorem r2428S2496N64 : Budget r2428Packed 2428 r2428Den 2496 64 78 := @join r2428Packed 2428 r2428Den 2496 32 32 29 49 r2428S2496N32 r2428S2528N32
private theorem r2428S2560N64 : Budget r2428Packed 2428 r2428Den 2560 64 157 := @join r2428Packed 2428 r2428Den 2560 32 32 80 77 r2428S2560N32 r2428S2592N32
private theorem r2428S2624N64 : Budget r2428Packed 2428 r2428Den 2624 64 481 := @join r2428Packed 2428 r2428Den 2624 32 32 218 263 r2428S2624N32 r2428S2656N32
private theorem r2428S2304N128 : Budget r2428Packed 2428 r2428Den 2304 128 71 := @join r2428Packed 2428 r2428Den 2304 64 64 4 67 r2428S2304N64 r2428S2368N64
private theorem r2428S2432N128 : Budget r2428Packed 2428 r2428Den 2432 128 126 := @join r2428Packed 2428 r2428Den 2432 64 64 48 78 r2428S2432N64 r2428S2496N64
private theorem r2428S2560N128 : Budget r2428Packed 2428 r2428Den 2560 128 638 := @join r2428Packed 2428 r2428Den 2560 64 64 157 481 r2428S2560N64 r2428S2624N64
private theorem r2428S2304N256 : Budget r2428Packed 2428 r2428Den 2304 256 197 := @join r2428Packed 2428 r2428Den 2304 128 128 71 126 r2428S2304N128 r2428S2432N128
private theorem r2428S2560N148 : Budget r2428Packed 2428 r2428Den 2560 148 642 := @join r2428Packed 2428 r2428Den 2560 128 20 638 4 r2428S2560N128 r2428S2688N20
private theorem r2428S2304N404 : Budget r2428Packed 2428 r2428Den 2304 404 839 := @join r2428Packed 2428 r2428Den 2304 256 148 197 642 r2428S2304N256 r2428S2560N148
theorem r2428Part3 : Budget r2428Packed 2428 r2428Den 2304 404 839 := r2428S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
