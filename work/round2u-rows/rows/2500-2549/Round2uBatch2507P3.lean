import Round2uBatch2507Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2507G144 : Budget r2507Packed 2507 r2507Den 2304 16 1 := by decide +kernel
private theorem r2507G145 : Budget r2507Packed 2507 r2507Den 2320 16 1 := by decide +kernel
private theorem r2507G146 : Budget r2507Packed 2507 r2507Den 2336 16 1 := by decide +kernel
private theorem r2507G147 : Budget r2507Packed 2507 r2507Den 2352 16 1 := by decide +kernel
private theorem r2507G148 : Budget r2507Packed 2507 r2507Den 2368 16 2 := by decide +kernel
private theorem r2507G149 : Budget r2507Packed 2507 r2507Den 2384 16 61 := by decide +kernel
private theorem r2507G150 : Budget r2507Packed 2507 r2507Den 2400 16 26 := by decide +kernel
private theorem r2507G151 : Budget r2507Packed 2507 r2507Den 2416 16 32 := by decide +kernel
private theorem r2507G152 : Budget r2507Packed 2507 r2507Den 2432 16 18 := by decide +kernel
private theorem r2507G153 : Budget r2507Packed 2507 r2507Den 2448 16 21 := by decide +kernel
private theorem r2507G154 : Budget r2507Packed 2507 r2507Den 2464 16 23 := by decide +kernel
private theorem r2507G155 : Budget r2507Packed 2507 r2507Den 2480 16 59 := by decide +kernel
private theorem r2507G156 : Budget r2507Packed 2507 r2507Den 2496 16 82 := by decide +kernel
private theorem r2507G157 : Budget r2507Packed 2507 r2507Den 2512 16 22 := by decide +kernel
private theorem r2507G158 : Budget r2507Packed 2507 r2507Den 2528 16 31 := by decide +kernel
private theorem r2507G159 : Budget r2507Packed 2507 r2507Den 2544 16 30 := by decide +kernel
private theorem r2507G160 : Budget r2507Packed 2507 r2507Den 2560 16 71 := by decide +kernel
private theorem r2507G161 : Budget r2507Packed 2507 r2507Den 2576 16 98 := by decide +kernel
private theorem r2507G162 : Budget r2507Packed 2507 r2507Den 2592 16 69 := by decide +kernel
private theorem r2507G163 : Budget r2507Packed 2507 r2507Den 2608 16 79 := by decide +kernel
private theorem r2507G164 : Budget r2507Packed 2507 r2507Den 2624 16 159 := by decide +kernel
private theorem r2507G165 : Budget r2507Packed 2507 r2507Den 2640 16 177 := by decide +kernel
private theorem r2507G166 : Budget r2507Packed 2507 r2507Den 2656 16 172 := by decide +kernel
private theorem r2507G167 : Budget r2507Packed 2507 r2507Den 2672 16 190 := by decide +kernel
private theorem r2507G168 : Budget r2507Packed 2507 r2507Den 2688 16 6 := by decide +kernel
private theorem r2507G169 : Budget r2507Packed 2507 r2507Den 2704 4 0 := by decide +kernel
private theorem r2507S2304N32 : Budget r2507Packed 2507 r2507Den 2304 32 2 := @join r2507Packed 2507 r2507Den 2304 16 16 1 1 r2507G144 r2507G145
private theorem r2507S2336N32 : Budget r2507Packed 2507 r2507Den 2336 32 2 := @join r2507Packed 2507 r2507Den 2336 16 16 1 1 r2507G146 r2507G147
private theorem r2507S2368N32 : Budget r2507Packed 2507 r2507Den 2368 32 63 := @join r2507Packed 2507 r2507Den 2368 16 16 2 61 r2507G148 r2507G149
private theorem r2507S2400N32 : Budget r2507Packed 2507 r2507Den 2400 32 58 := @join r2507Packed 2507 r2507Den 2400 16 16 26 32 r2507G150 r2507G151
private theorem r2507S2432N32 : Budget r2507Packed 2507 r2507Den 2432 32 39 := @join r2507Packed 2507 r2507Den 2432 16 16 18 21 r2507G152 r2507G153
private theorem r2507S2464N32 : Budget r2507Packed 2507 r2507Den 2464 32 82 := @join r2507Packed 2507 r2507Den 2464 16 16 23 59 r2507G154 r2507G155
private theorem r2507S2496N32 : Budget r2507Packed 2507 r2507Den 2496 32 104 := @join r2507Packed 2507 r2507Den 2496 16 16 82 22 r2507G156 r2507G157
private theorem r2507S2528N32 : Budget r2507Packed 2507 r2507Den 2528 32 61 := @join r2507Packed 2507 r2507Den 2528 16 16 31 30 r2507G158 r2507G159
private theorem r2507S2560N32 : Budget r2507Packed 2507 r2507Den 2560 32 169 := @join r2507Packed 2507 r2507Den 2560 16 16 71 98 r2507G160 r2507G161
private theorem r2507S2592N32 : Budget r2507Packed 2507 r2507Den 2592 32 148 := @join r2507Packed 2507 r2507Den 2592 16 16 69 79 r2507G162 r2507G163
private theorem r2507S2624N32 : Budget r2507Packed 2507 r2507Den 2624 32 336 := @join r2507Packed 2507 r2507Den 2624 16 16 159 177 r2507G164 r2507G165
private theorem r2507S2656N32 : Budget r2507Packed 2507 r2507Den 2656 32 362 := @join r2507Packed 2507 r2507Den 2656 16 16 172 190 r2507G166 r2507G167
private theorem r2507S2688N20 : Budget r2507Packed 2507 r2507Den 2688 20 6 := @join r2507Packed 2507 r2507Den 2688 16 4 6 0 r2507G168 r2507G169
private theorem r2507S2304N64 : Budget r2507Packed 2507 r2507Den 2304 64 4 := @join r2507Packed 2507 r2507Den 2304 32 32 2 2 r2507S2304N32 r2507S2336N32
private theorem r2507S2368N64 : Budget r2507Packed 2507 r2507Den 2368 64 121 := @join r2507Packed 2507 r2507Den 2368 32 32 63 58 r2507S2368N32 r2507S2400N32
private theorem r2507S2432N64 : Budget r2507Packed 2507 r2507Den 2432 64 121 := @join r2507Packed 2507 r2507Den 2432 32 32 39 82 r2507S2432N32 r2507S2464N32
private theorem r2507S2496N64 : Budget r2507Packed 2507 r2507Den 2496 64 165 := @join r2507Packed 2507 r2507Den 2496 32 32 104 61 r2507S2496N32 r2507S2528N32
private theorem r2507S2560N64 : Budget r2507Packed 2507 r2507Den 2560 64 317 := @join r2507Packed 2507 r2507Den 2560 32 32 169 148 r2507S2560N32 r2507S2592N32
private theorem r2507S2624N64 : Budget r2507Packed 2507 r2507Den 2624 64 698 := @join r2507Packed 2507 r2507Den 2624 32 32 336 362 r2507S2624N32 r2507S2656N32
private theorem r2507S2304N128 : Budget r2507Packed 2507 r2507Den 2304 128 125 := @join r2507Packed 2507 r2507Den 2304 64 64 4 121 r2507S2304N64 r2507S2368N64
private theorem r2507S2432N128 : Budget r2507Packed 2507 r2507Den 2432 128 286 := @join r2507Packed 2507 r2507Den 2432 64 64 121 165 r2507S2432N64 r2507S2496N64
private theorem r2507S2560N128 : Budget r2507Packed 2507 r2507Den 2560 128 1015 := @join r2507Packed 2507 r2507Den 2560 64 64 317 698 r2507S2560N64 r2507S2624N64
private theorem r2507S2304N256 : Budget r2507Packed 2507 r2507Den 2304 256 411 := @join r2507Packed 2507 r2507Den 2304 128 128 125 286 r2507S2304N128 r2507S2432N128
private theorem r2507S2560N148 : Budget r2507Packed 2507 r2507Den 2560 148 1021 := @join r2507Packed 2507 r2507Den 2560 128 20 1015 6 r2507S2560N128 r2507S2688N20
private theorem r2507S2304N404 : Budget r2507Packed 2507 r2507Den 2304 404 1432 := @join r2507Packed 2507 r2507Den 2304 256 148 411 1021 r2507S2304N256 r2507S2560N148
theorem r2507Part3 : Budget r2507Packed 2507 r2507Den 2304 404 1432 := r2507S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
