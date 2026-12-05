import Round2uBatch2587Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2587G144 : Budget r2587Packed 2587 r2587Den 2304 16 1 := by decide +kernel
private theorem r2587G145 : Budget r2587Packed 2587 r2587Den 2320 16 1 := by decide +kernel
private theorem r2587G146 : Budget r2587Packed 2587 r2587Den 2336 16 1 := by decide +kernel
private theorem r2587G147 : Budget r2587Packed 2587 r2587Den 2352 16 1 := by decide +kernel
private theorem r2587G148 : Budget r2587Packed 2587 r2587Den 2368 16 1 := by decide +kernel
private theorem r2587G149 : Budget r2587Packed 2587 r2587Den 2384 16 5 := by decide +kernel
private theorem r2587G150 : Budget r2587Packed 2587 r2587Den 2400 16 7 := by decide +kernel
private theorem r2587G151 : Budget r2587Packed 2587 r2587Den 2416 16 4 := by decide +kernel
private theorem r2587G152 : Budget r2587Packed 2587 r2587Den 2432 16 2 := by decide +kernel
private theorem r2587G153 : Budget r2587Packed 2587 r2587Den 2448 16 3 := by decide +kernel
private theorem r2587G154 : Budget r2587Packed 2587 r2587Den 2464 16 3 := by decide +kernel
private theorem r2587G155 : Budget r2587Packed 2587 r2587Den 2480 16 3 := by decide +kernel
private theorem r2587G156 : Budget r2587Packed 2587 r2587Den 2496 16 5 := by decide +kernel
private theorem r2587G157 : Budget r2587Packed 2587 r2587Den 2512 16 9 := by decide +kernel
private theorem r2587G158 : Budget r2587Packed 2587 r2587Den 2528 16 39 := by decide +kernel
private theorem r2587G159 : Budget r2587Packed 2587 r2587Den 2544 16 44 := by decide +kernel
private theorem r2587G160 : Budget r2587Packed 2587 r2587Den 2560 16 204 := by decide +kernel
private theorem r2587G161 : Budget r2587Packed 2587 r2587Den 2576 16 108 := by decide +kernel
private theorem r2587G162 : Budget r2587Packed 2587 r2587Den 2592 16 14 := by decide +kernel
private theorem r2587G163 : Budget r2587Packed 2587 r2587Den 2608 16 12 := by decide +kernel
private theorem r2587G164 : Budget r2587Packed 2587 r2587Den 2624 16 14 := by decide +kernel
private theorem r2587G165 : Budget r2587Packed 2587 r2587Den 2640 16 21 := by decide +kernel
private theorem r2587G166 : Budget r2587Packed 2587 r2587Den 2656 16 26 := by decide +kernel
private theorem r2587G167 : Budget r2587Packed 2587 r2587Den 2672 16 17 := by decide +kernel
private theorem r2587G168 : Budget r2587Packed 2587 r2587Den 2688 16 1 := by decide +kernel
private theorem r2587G169 : Budget r2587Packed 2587 r2587Den 2704 4 0 := by decide +kernel
private theorem r2587S2304N32 : Budget r2587Packed 2587 r2587Den 2304 32 2 := @join r2587Packed 2587 r2587Den 2304 16 16 1 1 r2587G144 r2587G145
private theorem r2587S2336N32 : Budget r2587Packed 2587 r2587Den 2336 32 2 := @join r2587Packed 2587 r2587Den 2336 16 16 1 1 r2587G146 r2587G147
private theorem r2587S2368N32 : Budget r2587Packed 2587 r2587Den 2368 32 6 := @join r2587Packed 2587 r2587Den 2368 16 16 1 5 r2587G148 r2587G149
private theorem r2587S2400N32 : Budget r2587Packed 2587 r2587Den 2400 32 11 := @join r2587Packed 2587 r2587Den 2400 16 16 7 4 r2587G150 r2587G151
private theorem r2587S2432N32 : Budget r2587Packed 2587 r2587Den 2432 32 5 := @join r2587Packed 2587 r2587Den 2432 16 16 2 3 r2587G152 r2587G153
private theorem r2587S2464N32 : Budget r2587Packed 2587 r2587Den 2464 32 6 := @join r2587Packed 2587 r2587Den 2464 16 16 3 3 r2587G154 r2587G155
private theorem r2587S2496N32 : Budget r2587Packed 2587 r2587Den 2496 32 14 := @join r2587Packed 2587 r2587Den 2496 16 16 5 9 r2587G156 r2587G157
private theorem r2587S2528N32 : Budget r2587Packed 2587 r2587Den 2528 32 83 := @join r2587Packed 2587 r2587Den 2528 16 16 39 44 r2587G158 r2587G159
private theorem r2587S2560N32 : Budget r2587Packed 2587 r2587Den 2560 32 312 := @join r2587Packed 2587 r2587Den 2560 16 16 204 108 r2587G160 r2587G161
private theorem r2587S2592N32 : Budget r2587Packed 2587 r2587Den 2592 32 26 := @join r2587Packed 2587 r2587Den 2592 16 16 14 12 r2587G162 r2587G163
private theorem r2587S2624N32 : Budget r2587Packed 2587 r2587Den 2624 32 35 := @join r2587Packed 2587 r2587Den 2624 16 16 14 21 r2587G164 r2587G165
private theorem r2587S2656N32 : Budget r2587Packed 2587 r2587Den 2656 32 43 := @join r2587Packed 2587 r2587Den 2656 16 16 26 17 r2587G166 r2587G167
private theorem r2587S2688N20 : Budget r2587Packed 2587 r2587Den 2688 20 1 := @join r2587Packed 2587 r2587Den 2688 16 4 1 0 r2587G168 r2587G169
private theorem r2587S2304N64 : Budget r2587Packed 2587 r2587Den 2304 64 4 := @join r2587Packed 2587 r2587Den 2304 32 32 2 2 r2587S2304N32 r2587S2336N32
private theorem r2587S2368N64 : Budget r2587Packed 2587 r2587Den 2368 64 17 := @join r2587Packed 2587 r2587Den 2368 32 32 6 11 r2587S2368N32 r2587S2400N32
private theorem r2587S2432N64 : Budget r2587Packed 2587 r2587Den 2432 64 11 := @join r2587Packed 2587 r2587Den 2432 32 32 5 6 r2587S2432N32 r2587S2464N32
private theorem r2587S2496N64 : Budget r2587Packed 2587 r2587Den 2496 64 97 := @join r2587Packed 2587 r2587Den 2496 32 32 14 83 r2587S2496N32 r2587S2528N32
private theorem r2587S2560N64 : Budget r2587Packed 2587 r2587Den 2560 64 338 := @join r2587Packed 2587 r2587Den 2560 32 32 312 26 r2587S2560N32 r2587S2592N32
private theorem r2587S2624N64 : Budget r2587Packed 2587 r2587Den 2624 64 78 := @join r2587Packed 2587 r2587Den 2624 32 32 35 43 r2587S2624N32 r2587S2656N32
private theorem r2587S2304N128 : Budget r2587Packed 2587 r2587Den 2304 128 21 := @join r2587Packed 2587 r2587Den 2304 64 64 4 17 r2587S2304N64 r2587S2368N64
private theorem r2587S2432N128 : Budget r2587Packed 2587 r2587Den 2432 128 108 := @join r2587Packed 2587 r2587Den 2432 64 64 11 97 r2587S2432N64 r2587S2496N64
private theorem r2587S2560N128 : Budget r2587Packed 2587 r2587Den 2560 128 416 := @join r2587Packed 2587 r2587Den 2560 64 64 338 78 r2587S2560N64 r2587S2624N64
private theorem r2587S2304N256 : Budget r2587Packed 2587 r2587Den 2304 256 129 := @join r2587Packed 2587 r2587Den 2304 128 128 21 108 r2587S2304N128 r2587S2432N128
private theorem r2587S2560N148 : Budget r2587Packed 2587 r2587Den 2560 148 417 := @join r2587Packed 2587 r2587Den 2560 128 20 416 1 r2587S2560N128 r2587S2688N20
private theorem r2587S2304N404 : Budget r2587Packed 2587 r2587Den 2304 404 546 := @join r2587Packed 2587 r2587Den 2304 256 148 129 417 r2587S2304N256 r2587S2560N148
theorem r2587Part3 : Budget r2587Packed 2587 r2587Den 2304 404 546 := r2587S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
