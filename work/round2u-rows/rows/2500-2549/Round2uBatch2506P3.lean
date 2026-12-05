import Round2uBatch2506Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2506G144 : Budget r2506Packed 2506 r2506Den 2304 16 1 := by decide +kernel
private theorem r2506G145 : Budget r2506Packed 2506 r2506Den 2320 16 1 := by decide +kernel
private theorem r2506G146 : Budget r2506Packed 2506 r2506Den 2336 16 1 := by decide +kernel
private theorem r2506G147 : Budget r2506Packed 2506 r2506Den 2352 16 1 := by decide +kernel
private theorem r2506G148 : Budget r2506Packed 2506 r2506Den 2368 16 6 := by decide +kernel
private theorem r2506G149 : Budget r2506Packed 2506 r2506Den 2384 16 203 := by decide +kernel
private theorem r2506G150 : Budget r2506Packed 2506 r2506Den 2400 16 139 := by decide +kernel
private theorem r2506G151 : Budget r2506Packed 2506 r2506Den 2416 16 160 := by decide +kernel
private theorem r2506G152 : Budget r2506Packed 2506 r2506Den 2432 16 116 := by decide +kernel
private theorem r2506G153 : Budget r2506Packed 2506 r2506Den 2448 16 80 := by decide +kernel
private theorem r2506G154 : Budget r2506Packed 2506 r2506Den 2464 16 95 := by decide +kernel
private theorem r2506G155 : Budget r2506Packed 2506 r2506Den 2480 16 86 := by decide +kernel
private theorem r2506G156 : Budget r2506Packed 2506 r2506Den 2496 16 48 := by decide +kernel
private theorem r2506G157 : Budget r2506Packed 2506 r2506Den 2512 16 126 := by decide +kernel
private theorem r2506G158 : Budget r2506Packed 2506 r2506Den 2528 16 91 := by decide +kernel
private theorem r2506G159 : Budget r2506Packed 2506 r2506Den 2544 16 244 := by decide +kernel
private theorem r2506G160 : Budget r2506Packed 2506 r2506Den 2560 16 267 := by decide +kernel
private theorem r2506G161 : Budget r2506Packed 2506 r2506Den 2576 16 190 := by decide +kernel
private theorem r2506G162 : Budget r2506Packed 2506 r2506Den 2592 16 241 := by decide +kernel
private theorem r2506G163 : Budget r2506Packed 2506 r2506Den 2608 16 338 := by decide +kernel
private theorem r2506G164 : Budget r2506Packed 2506 r2506Den 2624 16 481 := by decide +kernel
private theorem r2506G165 : Budget r2506Packed 2506 r2506Den 2640 16 951 := by decide +kernel
private theorem r2506G166 : Budget r2506Packed 2506 r2506Den 2656 16 1174 := by decide +kernel
private theorem r2506G167 : Budget r2506Packed 2506 r2506Den 2672 16 1093 := by decide +kernel
private theorem r2506G168 : Budget r2506Packed 2506 r2506Den 2688 16 28 := by decide +kernel
private theorem r2506G169 : Budget r2506Packed 2506 r2506Den 2704 4 0 := by decide +kernel
private theorem r2506S2304N32 : Budget r2506Packed 2506 r2506Den 2304 32 2 := @join r2506Packed 2506 r2506Den 2304 16 16 1 1 r2506G144 r2506G145
private theorem r2506S2336N32 : Budget r2506Packed 2506 r2506Den 2336 32 2 := @join r2506Packed 2506 r2506Den 2336 16 16 1 1 r2506G146 r2506G147
private theorem r2506S2368N32 : Budget r2506Packed 2506 r2506Den 2368 32 209 := @join r2506Packed 2506 r2506Den 2368 16 16 6 203 r2506G148 r2506G149
private theorem r2506S2400N32 : Budget r2506Packed 2506 r2506Den 2400 32 299 := @join r2506Packed 2506 r2506Den 2400 16 16 139 160 r2506G150 r2506G151
private theorem r2506S2432N32 : Budget r2506Packed 2506 r2506Den 2432 32 196 := @join r2506Packed 2506 r2506Den 2432 16 16 116 80 r2506G152 r2506G153
private theorem r2506S2464N32 : Budget r2506Packed 2506 r2506Den 2464 32 181 := @join r2506Packed 2506 r2506Den 2464 16 16 95 86 r2506G154 r2506G155
private theorem r2506S2496N32 : Budget r2506Packed 2506 r2506Den 2496 32 174 := @join r2506Packed 2506 r2506Den 2496 16 16 48 126 r2506G156 r2506G157
private theorem r2506S2528N32 : Budget r2506Packed 2506 r2506Den 2528 32 335 := @join r2506Packed 2506 r2506Den 2528 16 16 91 244 r2506G158 r2506G159
private theorem r2506S2560N32 : Budget r2506Packed 2506 r2506Den 2560 32 457 := @join r2506Packed 2506 r2506Den 2560 16 16 267 190 r2506G160 r2506G161
private theorem r2506S2592N32 : Budget r2506Packed 2506 r2506Den 2592 32 579 := @join r2506Packed 2506 r2506Den 2592 16 16 241 338 r2506G162 r2506G163
private theorem r2506S2624N32 : Budget r2506Packed 2506 r2506Den 2624 32 1432 := @join r2506Packed 2506 r2506Den 2624 16 16 481 951 r2506G164 r2506G165
private theorem r2506S2656N32 : Budget r2506Packed 2506 r2506Den 2656 32 2267 := @join r2506Packed 2506 r2506Den 2656 16 16 1174 1093 r2506G166 r2506G167
private theorem r2506S2688N20 : Budget r2506Packed 2506 r2506Den 2688 20 28 := @join r2506Packed 2506 r2506Den 2688 16 4 28 0 r2506G168 r2506G169
private theorem r2506S2304N64 : Budget r2506Packed 2506 r2506Den 2304 64 4 := @join r2506Packed 2506 r2506Den 2304 32 32 2 2 r2506S2304N32 r2506S2336N32
private theorem r2506S2368N64 : Budget r2506Packed 2506 r2506Den 2368 64 508 := @join r2506Packed 2506 r2506Den 2368 32 32 209 299 r2506S2368N32 r2506S2400N32
private theorem r2506S2432N64 : Budget r2506Packed 2506 r2506Den 2432 64 377 := @join r2506Packed 2506 r2506Den 2432 32 32 196 181 r2506S2432N32 r2506S2464N32
private theorem r2506S2496N64 : Budget r2506Packed 2506 r2506Den 2496 64 509 := @join r2506Packed 2506 r2506Den 2496 32 32 174 335 r2506S2496N32 r2506S2528N32
private theorem r2506S2560N64 : Budget r2506Packed 2506 r2506Den 2560 64 1036 := @join r2506Packed 2506 r2506Den 2560 32 32 457 579 r2506S2560N32 r2506S2592N32
private theorem r2506S2624N64 : Budget r2506Packed 2506 r2506Den 2624 64 3699 := @join r2506Packed 2506 r2506Den 2624 32 32 1432 2267 r2506S2624N32 r2506S2656N32
private theorem r2506S2304N128 : Budget r2506Packed 2506 r2506Den 2304 128 512 := @join r2506Packed 2506 r2506Den 2304 64 64 4 508 r2506S2304N64 r2506S2368N64
private theorem r2506S2432N128 : Budget r2506Packed 2506 r2506Den 2432 128 886 := @join r2506Packed 2506 r2506Den 2432 64 64 377 509 r2506S2432N64 r2506S2496N64
private theorem r2506S2560N128 : Budget r2506Packed 2506 r2506Den 2560 128 4735 := @join r2506Packed 2506 r2506Den 2560 64 64 1036 3699 r2506S2560N64 r2506S2624N64
private theorem r2506S2304N256 : Budget r2506Packed 2506 r2506Den 2304 256 1398 := @join r2506Packed 2506 r2506Den 2304 128 128 512 886 r2506S2304N128 r2506S2432N128
private theorem r2506S2560N148 : Budget r2506Packed 2506 r2506Den 2560 148 4763 := @join r2506Packed 2506 r2506Den 2560 128 20 4735 28 r2506S2560N128 r2506S2688N20
private theorem r2506S2304N404 : Budget r2506Packed 2506 r2506Den 2304 404 6161 := @join r2506Packed 2506 r2506Den 2304 256 148 1398 4763 r2506S2304N256 r2506S2560N148
theorem r2506Part3 : Budget r2506Packed 2506 r2506Den 2304 404 6161 := r2506S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
