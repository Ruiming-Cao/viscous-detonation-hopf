import Round2uBatch2097Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2097G144 : Budget r2097Packed 2097 r2097Den 2304 16 1 := by decide +kernel
private theorem r2097G145 : Budget r2097Packed 2097 r2097Den 2320 16 1 := by decide +kernel
private theorem r2097G146 : Budget r2097Packed 2097 r2097Den 2336 16 1 := by decide +kernel
private theorem r2097G147 : Budget r2097Packed 2097 r2097Den 2352 16 1 := by decide +kernel
private theorem r2097G148 : Budget r2097Packed 2097 r2097Den 2368 16 1 := by decide +kernel
private theorem r2097G149 : Budget r2097Packed 2097 r2097Den 2384 16 1 := by decide +kernel
private theorem r2097G150 : Budget r2097Packed 2097 r2097Den 2400 16 1 := by decide +kernel
private theorem r2097G151 : Budget r2097Packed 2097 r2097Den 2416 16 1 := by decide +kernel
private theorem r2097G152 : Budget r2097Packed 2097 r2097Den 2432 16 1 := by decide +kernel
private theorem r2097G153 : Budget r2097Packed 2097 r2097Den 2448 16 1 := by decide +kernel
private theorem r2097G154 : Budget r2097Packed 2097 r2097Den 2464 16 1 := by decide +kernel
private theorem r2097G155 : Budget r2097Packed 2097 r2097Den 2480 16 1 := by decide +kernel
private theorem r2097G156 : Budget r2097Packed 2097 r2097Den 2496 16 1 := by decide +kernel
private theorem r2097G157 : Budget r2097Packed 2097 r2097Den 2512 16 1 := by decide +kernel
private theorem r2097G158 : Budget r2097Packed 2097 r2097Den 2528 16 1 := by decide +kernel
private theorem r2097G159 : Budget r2097Packed 2097 r2097Den 2544 16 1 := by decide +kernel
private theorem r2097G160 : Budget r2097Packed 2097 r2097Den 2560 16 1 := by decide +kernel
private theorem r2097G161 : Budget r2097Packed 2097 r2097Den 2576 16 1 := by decide +kernel
private theorem r2097G162 : Budget r2097Packed 2097 r2097Den 2592 16 1 := by decide +kernel
private theorem r2097G163 : Budget r2097Packed 2097 r2097Den 2608 16 1 := by decide +kernel
private theorem r2097G164 : Budget r2097Packed 2097 r2097Den 2624 16 1 := by decide +kernel
private theorem r2097G165 : Budget r2097Packed 2097 r2097Den 2640 16 1 := by decide +kernel
private theorem r2097G166 : Budget r2097Packed 2097 r2097Den 2656 16 1 := by decide +kernel
private theorem r2097G167 : Budget r2097Packed 2097 r2097Den 2672 16 1 := by decide +kernel
private theorem r2097G168 : Budget r2097Packed 2097 r2097Den 2688 16 1 := by decide +kernel
private theorem r2097G169 : Budget r2097Packed 2097 r2097Den 2704 4 0 := by decide +kernel
private theorem r2097S2304N32 : Budget r2097Packed 2097 r2097Den 2304 32 2 := @join r2097Packed 2097 r2097Den 2304 16 16 1 1 r2097G144 r2097G145
private theorem r2097S2336N32 : Budget r2097Packed 2097 r2097Den 2336 32 2 := @join r2097Packed 2097 r2097Den 2336 16 16 1 1 r2097G146 r2097G147
private theorem r2097S2368N32 : Budget r2097Packed 2097 r2097Den 2368 32 2 := @join r2097Packed 2097 r2097Den 2368 16 16 1 1 r2097G148 r2097G149
private theorem r2097S2400N32 : Budget r2097Packed 2097 r2097Den 2400 32 2 := @join r2097Packed 2097 r2097Den 2400 16 16 1 1 r2097G150 r2097G151
private theorem r2097S2432N32 : Budget r2097Packed 2097 r2097Den 2432 32 2 := @join r2097Packed 2097 r2097Den 2432 16 16 1 1 r2097G152 r2097G153
private theorem r2097S2464N32 : Budget r2097Packed 2097 r2097Den 2464 32 2 := @join r2097Packed 2097 r2097Den 2464 16 16 1 1 r2097G154 r2097G155
private theorem r2097S2496N32 : Budget r2097Packed 2097 r2097Den 2496 32 2 := @join r2097Packed 2097 r2097Den 2496 16 16 1 1 r2097G156 r2097G157
private theorem r2097S2528N32 : Budget r2097Packed 2097 r2097Den 2528 32 2 := @join r2097Packed 2097 r2097Den 2528 16 16 1 1 r2097G158 r2097G159
private theorem r2097S2560N32 : Budget r2097Packed 2097 r2097Den 2560 32 2 := @join r2097Packed 2097 r2097Den 2560 16 16 1 1 r2097G160 r2097G161
private theorem r2097S2592N32 : Budget r2097Packed 2097 r2097Den 2592 32 2 := @join r2097Packed 2097 r2097Den 2592 16 16 1 1 r2097G162 r2097G163
private theorem r2097S2624N32 : Budget r2097Packed 2097 r2097Den 2624 32 2 := @join r2097Packed 2097 r2097Den 2624 16 16 1 1 r2097G164 r2097G165
private theorem r2097S2656N32 : Budget r2097Packed 2097 r2097Den 2656 32 2 := @join r2097Packed 2097 r2097Den 2656 16 16 1 1 r2097G166 r2097G167
private theorem r2097S2688N20 : Budget r2097Packed 2097 r2097Den 2688 20 1 := @join r2097Packed 2097 r2097Den 2688 16 4 1 0 r2097G168 r2097G169
private theorem r2097S2304N64 : Budget r2097Packed 2097 r2097Den 2304 64 4 := @join r2097Packed 2097 r2097Den 2304 32 32 2 2 r2097S2304N32 r2097S2336N32
private theorem r2097S2368N64 : Budget r2097Packed 2097 r2097Den 2368 64 4 := @join r2097Packed 2097 r2097Den 2368 32 32 2 2 r2097S2368N32 r2097S2400N32
private theorem r2097S2432N64 : Budget r2097Packed 2097 r2097Den 2432 64 4 := @join r2097Packed 2097 r2097Den 2432 32 32 2 2 r2097S2432N32 r2097S2464N32
private theorem r2097S2496N64 : Budget r2097Packed 2097 r2097Den 2496 64 4 := @join r2097Packed 2097 r2097Den 2496 32 32 2 2 r2097S2496N32 r2097S2528N32
private theorem r2097S2560N64 : Budget r2097Packed 2097 r2097Den 2560 64 4 := @join r2097Packed 2097 r2097Den 2560 32 32 2 2 r2097S2560N32 r2097S2592N32
private theorem r2097S2624N64 : Budget r2097Packed 2097 r2097Den 2624 64 4 := @join r2097Packed 2097 r2097Den 2624 32 32 2 2 r2097S2624N32 r2097S2656N32
private theorem r2097S2304N128 : Budget r2097Packed 2097 r2097Den 2304 128 8 := @join r2097Packed 2097 r2097Den 2304 64 64 4 4 r2097S2304N64 r2097S2368N64
private theorem r2097S2432N128 : Budget r2097Packed 2097 r2097Den 2432 128 8 := @join r2097Packed 2097 r2097Den 2432 64 64 4 4 r2097S2432N64 r2097S2496N64
private theorem r2097S2560N128 : Budget r2097Packed 2097 r2097Den 2560 128 8 := @join r2097Packed 2097 r2097Den 2560 64 64 4 4 r2097S2560N64 r2097S2624N64
private theorem r2097S2304N256 : Budget r2097Packed 2097 r2097Den 2304 256 16 := @join r2097Packed 2097 r2097Den 2304 128 128 8 8 r2097S2304N128 r2097S2432N128
private theorem r2097S2560N148 : Budget r2097Packed 2097 r2097Den 2560 148 9 := @join r2097Packed 2097 r2097Den 2560 128 20 8 1 r2097S2560N128 r2097S2688N20
private theorem r2097S2304N404 : Budget r2097Packed 2097 r2097Den 2304 404 25 := @join r2097Packed 2097 r2097Den 2304 256 148 16 9 r2097S2304N256 r2097S2560N148
theorem r2097Part3 : Budget r2097Packed 2097 r2097Den 2304 404 25 := r2097S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
