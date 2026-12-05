import Round2uBatch2488Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2488G144 : Budget r2488Packed 2488 r2488Den 2304 16 1 := by decide +kernel
private theorem r2488G145 : Budget r2488Packed 2488 r2488Den 2320 16 1 := by decide +kernel
private theorem r2488G146 : Budget r2488Packed 2488 r2488Den 2336 16 1 := by decide +kernel
private theorem r2488G147 : Budget r2488Packed 2488 r2488Den 2352 16 1 := by decide +kernel
private theorem r2488G148 : Budget r2488Packed 2488 r2488Den 2368 16 1 := by decide +kernel
private theorem r2488G149 : Budget r2488Packed 2488 r2488Den 2384 16 31 := by decide +kernel
private theorem r2488G150 : Budget r2488Packed 2488 r2488Den 2400 16 34 := by decide +kernel
private theorem r2488G151 : Budget r2488Packed 2488 r2488Den 2416 16 30 := by decide +kernel
private theorem r2488G152 : Budget r2488Packed 2488 r2488Den 2432 16 22 := by decide +kernel
private theorem r2488G153 : Budget r2488Packed 2488 r2488Den 2448 16 33 := by decide +kernel
private theorem r2488G154 : Budget r2488Packed 2488 r2488Den 2464 16 16 := by decide +kernel
private theorem r2488G155 : Budget r2488Packed 2488 r2488Den 2480 16 22 := by decide +kernel
private theorem r2488G156 : Budget r2488Packed 2488 r2488Den 2496 16 16 := by decide +kernel
private theorem r2488G157 : Budget r2488Packed 2488 r2488Den 2512 16 24 := by decide +kernel
private theorem r2488G158 : Budget r2488Packed 2488 r2488Den 2528 16 16 := by decide +kernel
private theorem r2488G159 : Budget r2488Packed 2488 r2488Den 2544 16 29 := by decide +kernel
private theorem r2488G160 : Budget r2488Packed 2488 r2488Den 2560 16 49 := by decide +kernel
private theorem r2488G161 : Budget r2488Packed 2488 r2488Den 2576 16 29 := by decide +kernel
private theorem r2488G162 : Budget r2488Packed 2488 r2488Den 2592 16 90 := by decide +kernel
private theorem r2488G163 : Budget r2488Packed 2488 r2488Den 2608 16 50 := by decide +kernel
private theorem r2488G164 : Budget r2488Packed 2488 r2488Den 2624 16 64 := by decide +kernel
private theorem r2488G165 : Budget r2488Packed 2488 r2488Den 2640 16 143 := by decide +kernel
private theorem r2488G166 : Budget r2488Packed 2488 r2488Den 2656 16 138 := by decide +kernel
private theorem r2488G167 : Budget r2488Packed 2488 r2488Den 2672 16 130 := by decide +kernel
private theorem r2488G168 : Budget r2488Packed 2488 r2488Den 2688 16 4 := by decide +kernel
private theorem r2488G169 : Budget r2488Packed 2488 r2488Den 2704 4 0 := by decide +kernel
private theorem r2488S2304N32 : Budget r2488Packed 2488 r2488Den 2304 32 2 := @join r2488Packed 2488 r2488Den 2304 16 16 1 1 r2488G144 r2488G145
private theorem r2488S2336N32 : Budget r2488Packed 2488 r2488Den 2336 32 2 := @join r2488Packed 2488 r2488Den 2336 16 16 1 1 r2488G146 r2488G147
private theorem r2488S2368N32 : Budget r2488Packed 2488 r2488Den 2368 32 32 := @join r2488Packed 2488 r2488Den 2368 16 16 1 31 r2488G148 r2488G149
private theorem r2488S2400N32 : Budget r2488Packed 2488 r2488Den 2400 32 64 := @join r2488Packed 2488 r2488Den 2400 16 16 34 30 r2488G150 r2488G151
private theorem r2488S2432N32 : Budget r2488Packed 2488 r2488Den 2432 32 55 := @join r2488Packed 2488 r2488Den 2432 16 16 22 33 r2488G152 r2488G153
private theorem r2488S2464N32 : Budget r2488Packed 2488 r2488Den 2464 32 38 := @join r2488Packed 2488 r2488Den 2464 16 16 16 22 r2488G154 r2488G155
private theorem r2488S2496N32 : Budget r2488Packed 2488 r2488Den 2496 32 40 := @join r2488Packed 2488 r2488Den 2496 16 16 16 24 r2488G156 r2488G157
private theorem r2488S2528N32 : Budget r2488Packed 2488 r2488Den 2528 32 45 := @join r2488Packed 2488 r2488Den 2528 16 16 16 29 r2488G158 r2488G159
private theorem r2488S2560N32 : Budget r2488Packed 2488 r2488Den 2560 32 78 := @join r2488Packed 2488 r2488Den 2560 16 16 49 29 r2488G160 r2488G161
private theorem r2488S2592N32 : Budget r2488Packed 2488 r2488Den 2592 32 140 := @join r2488Packed 2488 r2488Den 2592 16 16 90 50 r2488G162 r2488G163
private theorem r2488S2624N32 : Budget r2488Packed 2488 r2488Den 2624 32 207 := @join r2488Packed 2488 r2488Den 2624 16 16 64 143 r2488G164 r2488G165
private theorem r2488S2656N32 : Budget r2488Packed 2488 r2488Den 2656 32 268 := @join r2488Packed 2488 r2488Den 2656 16 16 138 130 r2488G166 r2488G167
private theorem r2488S2688N20 : Budget r2488Packed 2488 r2488Den 2688 20 4 := @join r2488Packed 2488 r2488Den 2688 16 4 4 0 r2488G168 r2488G169
private theorem r2488S2304N64 : Budget r2488Packed 2488 r2488Den 2304 64 4 := @join r2488Packed 2488 r2488Den 2304 32 32 2 2 r2488S2304N32 r2488S2336N32
private theorem r2488S2368N64 : Budget r2488Packed 2488 r2488Den 2368 64 96 := @join r2488Packed 2488 r2488Den 2368 32 32 32 64 r2488S2368N32 r2488S2400N32
private theorem r2488S2432N64 : Budget r2488Packed 2488 r2488Den 2432 64 93 := @join r2488Packed 2488 r2488Den 2432 32 32 55 38 r2488S2432N32 r2488S2464N32
private theorem r2488S2496N64 : Budget r2488Packed 2488 r2488Den 2496 64 85 := @join r2488Packed 2488 r2488Den 2496 32 32 40 45 r2488S2496N32 r2488S2528N32
private theorem r2488S2560N64 : Budget r2488Packed 2488 r2488Den 2560 64 218 := @join r2488Packed 2488 r2488Den 2560 32 32 78 140 r2488S2560N32 r2488S2592N32
private theorem r2488S2624N64 : Budget r2488Packed 2488 r2488Den 2624 64 475 := @join r2488Packed 2488 r2488Den 2624 32 32 207 268 r2488S2624N32 r2488S2656N32
private theorem r2488S2304N128 : Budget r2488Packed 2488 r2488Den 2304 128 100 := @join r2488Packed 2488 r2488Den 2304 64 64 4 96 r2488S2304N64 r2488S2368N64
private theorem r2488S2432N128 : Budget r2488Packed 2488 r2488Den 2432 128 178 := @join r2488Packed 2488 r2488Den 2432 64 64 93 85 r2488S2432N64 r2488S2496N64
private theorem r2488S2560N128 : Budget r2488Packed 2488 r2488Den 2560 128 693 := @join r2488Packed 2488 r2488Den 2560 64 64 218 475 r2488S2560N64 r2488S2624N64
private theorem r2488S2304N256 : Budget r2488Packed 2488 r2488Den 2304 256 278 := @join r2488Packed 2488 r2488Den 2304 128 128 100 178 r2488S2304N128 r2488S2432N128
private theorem r2488S2560N148 : Budget r2488Packed 2488 r2488Den 2560 148 697 := @join r2488Packed 2488 r2488Den 2560 128 20 693 4 r2488S2560N128 r2488S2688N20
private theorem r2488S2304N404 : Budget r2488Packed 2488 r2488Den 2304 404 975 := @join r2488Packed 2488 r2488Den 2304 256 148 278 697 r2488S2304N256 r2488S2560N148
theorem r2488Part3 : Budget r2488Packed 2488 r2488Den 2304 404 975 := r2488S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
