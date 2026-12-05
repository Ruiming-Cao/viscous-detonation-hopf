import Round2uBatch1029Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1029G144 : Budget r1029Packed 1029 r1029Den 2304 16 1 := by decide +kernel
private theorem r1029G145 : Budget r1029Packed 1029 r1029Den 2320 16 1 := by decide +kernel
private theorem r1029G146 : Budget r1029Packed 1029 r1029Den 2336 16 1 := by decide +kernel
private theorem r1029G147 : Budget r1029Packed 1029 r1029Den 2352 16 1 := by decide +kernel
private theorem r1029G148 : Budget r1029Packed 1029 r1029Den 2368 16 1 := by decide +kernel
private theorem r1029G149 : Budget r1029Packed 1029 r1029Den 2384 16 1 := by decide +kernel
private theorem r1029G150 : Budget r1029Packed 1029 r1029Den 2400 16 1 := by decide +kernel
private theorem r1029G151 : Budget r1029Packed 1029 r1029Den 2416 16 1 := by decide +kernel
private theorem r1029G152 : Budget r1029Packed 1029 r1029Den 2432 16 1 := by decide +kernel
private theorem r1029G153 : Budget r1029Packed 1029 r1029Den 2448 16 1 := by decide +kernel
private theorem r1029G154 : Budget r1029Packed 1029 r1029Den 2464 16 1 := by decide +kernel
private theorem r1029G155 : Budget r1029Packed 1029 r1029Den 2480 16 1 := by decide +kernel
private theorem r1029G156 : Budget r1029Packed 1029 r1029Den 2496 16 1 := by decide +kernel
private theorem r1029G157 : Budget r1029Packed 1029 r1029Den 2512 16 1 := by decide +kernel
private theorem r1029G158 : Budget r1029Packed 1029 r1029Den 2528 16 1 := by decide +kernel
private theorem r1029G159 : Budget r1029Packed 1029 r1029Den 2544 16 1 := by decide +kernel
private theorem r1029G160 : Budget r1029Packed 1029 r1029Den 2560 16 1 := by decide +kernel
private theorem r1029G161 : Budget r1029Packed 1029 r1029Den 2576 16 1 := by decide +kernel
private theorem r1029G162 : Budget r1029Packed 1029 r1029Den 2592 16 1 := by decide +kernel
private theorem r1029G163 : Budget r1029Packed 1029 r1029Den 2608 16 1 := by decide +kernel
private theorem r1029G164 : Budget r1029Packed 1029 r1029Den 2624 16 1 := by decide +kernel
private theorem r1029G165 : Budget r1029Packed 1029 r1029Den 2640 16 1 := by decide +kernel
private theorem r1029G166 : Budget r1029Packed 1029 r1029Den 2656 16 1 := by decide +kernel
private theorem r1029G167 : Budget r1029Packed 1029 r1029Den 2672 16 1 := by decide +kernel
private theorem r1029G168 : Budget r1029Packed 1029 r1029Den 2688 16 1 := by decide +kernel
private theorem r1029G169 : Budget r1029Packed 1029 r1029Den 2704 4 0 := by decide +kernel
private theorem r1029S2304N32 : Budget r1029Packed 1029 r1029Den 2304 32 2 := @join r1029Packed 1029 r1029Den 2304 16 16 1 1 r1029G144 r1029G145
private theorem r1029S2336N32 : Budget r1029Packed 1029 r1029Den 2336 32 2 := @join r1029Packed 1029 r1029Den 2336 16 16 1 1 r1029G146 r1029G147
private theorem r1029S2368N32 : Budget r1029Packed 1029 r1029Den 2368 32 2 := @join r1029Packed 1029 r1029Den 2368 16 16 1 1 r1029G148 r1029G149
private theorem r1029S2400N32 : Budget r1029Packed 1029 r1029Den 2400 32 2 := @join r1029Packed 1029 r1029Den 2400 16 16 1 1 r1029G150 r1029G151
private theorem r1029S2432N32 : Budget r1029Packed 1029 r1029Den 2432 32 2 := @join r1029Packed 1029 r1029Den 2432 16 16 1 1 r1029G152 r1029G153
private theorem r1029S2464N32 : Budget r1029Packed 1029 r1029Den 2464 32 2 := @join r1029Packed 1029 r1029Den 2464 16 16 1 1 r1029G154 r1029G155
private theorem r1029S2496N32 : Budget r1029Packed 1029 r1029Den 2496 32 2 := @join r1029Packed 1029 r1029Den 2496 16 16 1 1 r1029G156 r1029G157
private theorem r1029S2528N32 : Budget r1029Packed 1029 r1029Den 2528 32 2 := @join r1029Packed 1029 r1029Den 2528 16 16 1 1 r1029G158 r1029G159
private theorem r1029S2560N32 : Budget r1029Packed 1029 r1029Den 2560 32 2 := @join r1029Packed 1029 r1029Den 2560 16 16 1 1 r1029G160 r1029G161
private theorem r1029S2592N32 : Budget r1029Packed 1029 r1029Den 2592 32 2 := @join r1029Packed 1029 r1029Den 2592 16 16 1 1 r1029G162 r1029G163
private theorem r1029S2624N32 : Budget r1029Packed 1029 r1029Den 2624 32 2 := @join r1029Packed 1029 r1029Den 2624 16 16 1 1 r1029G164 r1029G165
private theorem r1029S2656N32 : Budget r1029Packed 1029 r1029Den 2656 32 2 := @join r1029Packed 1029 r1029Den 2656 16 16 1 1 r1029G166 r1029G167
private theorem r1029S2688N20 : Budget r1029Packed 1029 r1029Den 2688 20 1 := @join r1029Packed 1029 r1029Den 2688 16 4 1 0 r1029G168 r1029G169
private theorem r1029S2304N64 : Budget r1029Packed 1029 r1029Den 2304 64 4 := @join r1029Packed 1029 r1029Den 2304 32 32 2 2 r1029S2304N32 r1029S2336N32
private theorem r1029S2368N64 : Budget r1029Packed 1029 r1029Den 2368 64 4 := @join r1029Packed 1029 r1029Den 2368 32 32 2 2 r1029S2368N32 r1029S2400N32
private theorem r1029S2432N64 : Budget r1029Packed 1029 r1029Den 2432 64 4 := @join r1029Packed 1029 r1029Den 2432 32 32 2 2 r1029S2432N32 r1029S2464N32
private theorem r1029S2496N64 : Budget r1029Packed 1029 r1029Den 2496 64 4 := @join r1029Packed 1029 r1029Den 2496 32 32 2 2 r1029S2496N32 r1029S2528N32
private theorem r1029S2560N64 : Budget r1029Packed 1029 r1029Den 2560 64 4 := @join r1029Packed 1029 r1029Den 2560 32 32 2 2 r1029S2560N32 r1029S2592N32
private theorem r1029S2624N64 : Budget r1029Packed 1029 r1029Den 2624 64 4 := @join r1029Packed 1029 r1029Den 2624 32 32 2 2 r1029S2624N32 r1029S2656N32
private theorem r1029S2304N128 : Budget r1029Packed 1029 r1029Den 2304 128 8 := @join r1029Packed 1029 r1029Den 2304 64 64 4 4 r1029S2304N64 r1029S2368N64
private theorem r1029S2432N128 : Budget r1029Packed 1029 r1029Den 2432 128 8 := @join r1029Packed 1029 r1029Den 2432 64 64 4 4 r1029S2432N64 r1029S2496N64
private theorem r1029S2560N128 : Budget r1029Packed 1029 r1029Den 2560 128 8 := @join r1029Packed 1029 r1029Den 2560 64 64 4 4 r1029S2560N64 r1029S2624N64
private theorem r1029S2304N256 : Budget r1029Packed 1029 r1029Den 2304 256 16 := @join r1029Packed 1029 r1029Den 2304 128 128 8 8 r1029S2304N128 r1029S2432N128
private theorem r1029S2560N148 : Budget r1029Packed 1029 r1029Den 2560 148 9 := @join r1029Packed 1029 r1029Den 2560 128 20 8 1 r1029S2560N128 r1029S2688N20
private theorem r1029S2304N404 : Budget r1029Packed 1029 r1029Den 2304 404 25 := @join r1029Packed 1029 r1029Den 2304 256 148 16 9 r1029S2304N256 r1029S2560N148
theorem r1029Part3 : Budget r1029Packed 1029 r1029Den 2304 404 25 := r1029S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
