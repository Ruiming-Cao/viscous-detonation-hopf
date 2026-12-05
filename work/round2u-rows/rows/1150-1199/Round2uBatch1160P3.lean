import Round2uBatch1160Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1160G144 : Budget r1160Packed 1160 r1160Den 2304 16 1 := by decide +kernel
private theorem r1160G145 : Budget r1160Packed 1160 r1160Den 2320 16 1 := by decide +kernel
private theorem r1160G146 : Budget r1160Packed 1160 r1160Den 2336 16 1 := by decide +kernel
private theorem r1160G147 : Budget r1160Packed 1160 r1160Den 2352 16 1 := by decide +kernel
private theorem r1160G148 : Budget r1160Packed 1160 r1160Den 2368 16 1 := by decide +kernel
private theorem r1160G149 : Budget r1160Packed 1160 r1160Den 2384 16 1 := by decide +kernel
private theorem r1160G150 : Budget r1160Packed 1160 r1160Den 2400 16 1 := by decide +kernel
private theorem r1160G151 : Budget r1160Packed 1160 r1160Den 2416 16 1 := by decide +kernel
private theorem r1160G152 : Budget r1160Packed 1160 r1160Den 2432 16 1 := by decide +kernel
private theorem r1160G153 : Budget r1160Packed 1160 r1160Den 2448 16 1 := by decide +kernel
private theorem r1160G154 : Budget r1160Packed 1160 r1160Den 2464 16 1 := by decide +kernel
private theorem r1160G155 : Budget r1160Packed 1160 r1160Den 2480 16 1 := by decide +kernel
private theorem r1160G156 : Budget r1160Packed 1160 r1160Den 2496 16 1 := by decide +kernel
private theorem r1160G157 : Budget r1160Packed 1160 r1160Den 2512 16 1 := by decide +kernel
private theorem r1160G158 : Budget r1160Packed 1160 r1160Den 2528 16 1 := by decide +kernel
private theorem r1160G159 : Budget r1160Packed 1160 r1160Den 2544 16 1 := by decide +kernel
private theorem r1160G160 : Budget r1160Packed 1160 r1160Den 2560 16 1 := by decide +kernel
private theorem r1160G161 : Budget r1160Packed 1160 r1160Den 2576 16 1 := by decide +kernel
private theorem r1160G162 : Budget r1160Packed 1160 r1160Den 2592 16 1 := by decide +kernel
private theorem r1160G163 : Budget r1160Packed 1160 r1160Den 2608 16 1 := by decide +kernel
private theorem r1160G164 : Budget r1160Packed 1160 r1160Den 2624 16 1 := by decide +kernel
private theorem r1160G165 : Budget r1160Packed 1160 r1160Den 2640 16 1 := by decide +kernel
private theorem r1160G166 : Budget r1160Packed 1160 r1160Den 2656 16 1 := by decide +kernel
private theorem r1160G167 : Budget r1160Packed 1160 r1160Den 2672 16 1 := by decide +kernel
private theorem r1160G168 : Budget r1160Packed 1160 r1160Den 2688 16 1 := by decide +kernel
private theorem r1160G169 : Budget r1160Packed 1160 r1160Den 2704 4 0 := by decide +kernel
private theorem r1160S2304N32 : Budget r1160Packed 1160 r1160Den 2304 32 2 := @join r1160Packed 1160 r1160Den 2304 16 16 1 1 r1160G144 r1160G145
private theorem r1160S2336N32 : Budget r1160Packed 1160 r1160Den 2336 32 2 := @join r1160Packed 1160 r1160Den 2336 16 16 1 1 r1160G146 r1160G147
private theorem r1160S2368N32 : Budget r1160Packed 1160 r1160Den 2368 32 2 := @join r1160Packed 1160 r1160Den 2368 16 16 1 1 r1160G148 r1160G149
private theorem r1160S2400N32 : Budget r1160Packed 1160 r1160Den 2400 32 2 := @join r1160Packed 1160 r1160Den 2400 16 16 1 1 r1160G150 r1160G151
private theorem r1160S2432N32 : Budget r1160Packed 1160 r1160Den 2432 32 2 := @join r1160Packed 1160 r1160Den 2432 16 16 1 1 r1160G152 r1160G153
private theorem r1160S2464N32 : Budget r1160Packed 1160 r1160Den 2464 32 2 := @join r1160Packed 1160 r1160Den 2464 16 16 1 1 r1160G154 r1160G155
private theorem r1160S2496N32 : Budget r1160Packed 1160 r1160Den 2496 32 2 := @join r1160Packed 1160 r1160Den 2496 16 16 1 1 r1160G156 r1160G157
private theorem r1160S2528N32 : Budget r1160Packed 1160 r1160Den 2528 32 2 := @join r1160Packed 1160 r1160Den 2528 16 16 1 1 r1160G158 r1160G159
private theorem r1160S2560N32 : Budget r1160Packed 1160 r1160Den 2560 32 2 := @join r1160Packed 1160 r1160Den 2560 16 16 1 1 r1160G160 r1160G161
private theorem r1160S2592N32 : Budget r1160Packed 1160 r1160Den 2592 32 2 := @join r1160Packed 1160 r1160Den 2592 16 16 1 1 r1160G162 r1160G163
private theorem r1160S2624N32 : Budget r1160Packed 1160 r1160Den 2624 32 2 := @join r1160Packed 1160 r1160Den 2624 16 16 1 1 r1160G164 r1160G165
private theorem r1160S2656N32 : Budget r1160Packed 1160 r1160Den 2656 32 2 := @join r1160Packed 1160 r1160Den 2656 16 16 1 1 r1160G166 r1160G167
private theorem r1160S2688N20 : Budget r1160Packed 1160 r1160Den 2688 20 1 := @join r1160Packed 1160 r1160Den 2688 16 4 1 0 r1160G168 r1160G169
private theorem r1160S2304N64 : Budget r1160Packed 1160 r1160Den 2304 64 4 := @join r1160Packed 1160 r1160Den 2304 32 32 2 2 r1160S2304N32 r1160S2336N32
private theorem r1160S2368N64 : Budget r1160Packed 1160 r1160Den 2368 64 4 := @join r1160Packed 1160 r1160Den 2368 32 32 2 2 r1160S2368N32 r1160S2400N32
private theorem r1160S2432N64 : Budget r1160Packed 1160 r1160Den 2432 64 4 := @join r1160Packed 1160 r1160Den 2432 32 32 2 2 r1160S2432N32 r1160S2464N32
private theorem r1160S2496N64 : Budget r1160Packed 1160 r1160Den 2496 64 4 := @join r1160Packed 1160 r1160Den 2496 32 32 2 2 r1160S2496N32 r1160S2528N32
private theorem r1160S2560N64 : Budget r1160Packed 1160 r1160Den 2560 64 4 := @join r1160Packed 1160 r1160Den 2560 32 32 2 2 r1160S2560N32 r1160S2592N32
private theorem r1160S2624N64 : Budget r1160Packed 1160 r1160Den 2624 64 4 := @join r1160Packed 1160 r1160Den 2624 32 32 2 2 r1160S2624N32 r1160S2656N32
private theorem r1160S2304N128 : Budget r1160Packed 1160 r1160Den 2304 128 8 := @join r1160Packed 1160 r1160Den 2304 64 64 4 4 r1160S2304N64 r1160S2368N64
private theorem r1160S2432N128 : Budget r1160Packed 1160 r1160Den 2432 128 8 := @join r1160Packed 1160 r1160Den 2432 64 64 4 4 r1160S2432N64 r1160S2496N64
private theorem r1160S2560N128 : Budget r1160Packed 1160 r1160Den 2560 128 8 := @join r1160Packed 1160 r1160Den 2560 64 64 4 4 r1160S2560N64 r1160S2624N64
private theorem r1160S2304N256 : Budget r1160Packed 1160 r1160Den 2304 256 16 := @join r1160Packed 1160 r1160Den 2304 128 128 8 8 r1160S2304N128 r1160S2432N128
private theorem r1160S2560N148 : Budget r1160Packed 1160 r1160Den 2560 148 9 := @join r1160Packed 1160 r1160Den 2560 128 20 8 1 r1160S2560N128 r1160S2688N20
private theorem r1160S2304N404 : Budget r1160Packed 1160 r1160Den 2304 404 25 := @join r1160Packed 1160 r1160Den 2304 256 148 16 9 r1160S2304N256 r1160S2560N148
theorem r1160Part3 : Budget r1160Packed 1160 r1160Den 2304 404 25 := r1160S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
