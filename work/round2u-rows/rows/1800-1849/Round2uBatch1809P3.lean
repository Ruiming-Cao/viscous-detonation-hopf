import Round2uBatch1809Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1809G144 : Budget r1809Packed 1809 r1809Den 2304 16 1 := by decide +kernel
private theorem r1809G145 : Budget r1809Packed 1809 r1809Den 2320 16 1 := by decide +kernel
private theorem r1809G146 : Budget r1809Packed 1809 r1809Den 2336 16 1 := by decide +kernel
private theorem r1809G147 : Budget r1809Packed 1809 r1809Den 2352 16 1 := by decide +kernel
private theorem r1809G148 : Budget r1809Packed 1809 r1809Den 2368 16 1 := by decide +kernel
private theorem r1809G149 : Budget r1809Packed 1809 r1809Den 2384 16 1 := by decide +kernel
private theorem r1809G150 : Budget r1809Packed 1809 r1809Den 2400 16 1 := by decide +kernel
private theorem r1809G151 : Budget r1809Packed 1809 r1809Den 2416 16 1 := by decide +kernel
private theorem r1809G152 : Budget r1809Packed 1809 r1809Den 2432 16 1 := by decide +kernel
private theorem r1809G153 : Budget r1809Packed 1809 r1809Den 2448 16 1 := by decide +kernel
private theorem r1809G154 : Budget r1809Packed 1809 r1809Den 2464 16 1 := by decide +kernel
private theorem r1809G155 : Budget r1809Packed 1809 r1809Den 2480 16 1 := by decide +kernel
private theorem r1809G156 : Budget r1809Packed 1809 r1809Den 2496 16 1 := by decide +kernel
private theorem r1809G157 : Budget r1809Packed 1809 r1809Den 2512 16 1 := by decide +kernel
private theorem r1809G158 : Budget r1809Packed 1809 r1809Den 2528 16 1 := by decide +kernel
private theorem r1809G159 : Budget r1809Packed 1809 r1809Den 2544 16 1 := by decide +kernel
private theorem r1809G160 : Budget r1809Packed 1809 r1809Den 2560 16 1 := by decide +kernel
private theorem r1809G161 : Budget r1809Packed 1809 r1809Den 2576 16 1 := by decide +kernel
private theorem r1809G162 : Budget r1809Packed 1809 r1809Den 2592 16 1 := by decide +kernel
private theorem r1809G163 : Budget r1809Packed 1809 r1809Den 2608 16 1 := by decide +kernel
private theorem r1809G164 : Budget r1809Packed 1809 r1809Den 2624 16 1 := by decide +kernel
private theorem r1809G165 : Budget r1809Packed 1809 r1809Den 2640 16 1 := by decide +kernel
private theorem r1809G166 : Budget r1809Packed 1809 r1809Den 2656 16 1 := by decide +kernel
private theorem r1809G167 : Budget r1809Packed 1809 r1809Den 2672 16 1 := by decide +kernel
private theorem r1809G168 : Budget r1809Packed 1809 r1809Den 2688 16 1 := by decide +kernel
private theorem r1809G169 : Budget r1809Packed 1809 r1809Den 2704 4 0 := by decide +kernel
private theorem r1809S2304N32 : Budget r1809Packed 1809 r1809Den 2304 32 2 := @join r1809Packed 1809 r1809Den 2304 16 16 1 1 r1809G144 r1809G145
private theorem r1809S2336N32 : Budget r1809Packed 1809 r1809Den 2336 32 2 := @join r1809Packed 1809 r1809Den 2336 16 16 1 1 r1809G146 r1809G147
private theorem r1809S2368N32 : Budget r1809Packed 1809 r1809Den 2368 32 2 := @join r1809Packed 1809 r1809Den 2368 16 16 1 1 r1809G148 r1809G149
private theorem r1809S2400N32 : Budget r1809Packed 1809 r1809Den 2400 32 2 := @join r1809Packed 1809 r1809Den 2400 16 16 1 1 r1809G150 r1809G151
private theorem r1809S2432N32 : Budget r1809Packed 1809 r1809Den 2432 32 2 := @join r1809Packed 1809 r1809Den 2432 16 16 1 1 r1809G152 r1809G153
private theorem r1809S2464N32 : Budget r1809Packed 1809 r1809Den 2464 32 2 := @join r1809Packed 1809 r1809Den 2464 16 16 1 1 r1809G154 r1809G155
private theorem r1809S2496N32 : Budget r1809Packed 1809 r1809Den 2496 32 2 := @join r1809Packed 1809 r1809Den 2496 16 16 1 1 r1809G156 r1809G157
private theorem r1809S2528N32 : Budget r1809Packed 1809 r1809Den 2528 32 2 := @join r1809Packed 1809 r1809Den 2528 16 16 1 1 r1809G158 r1809G159
private theorem r1809S2560N32 : Budget r1809Packed 1809 r1809Den 2560 32 2 := @join r1809Packed 1809 r1809Den 2560 16 16 1 1 r1809G160 r1809G161
private theorem r1809S2592N32 : Budget r1809Packed 1809 r1809Den 2592 32 2 := @join r1809Packed 1809 r1809Den 2592 16 16 1 1 r1809G162 r1809G163
private theorem r1809S2624N32 : Budget r1809Packed 1809 r1809Den 2624 32 2 := @join r1809Packed 1809 r1809Den 2624 16 16 1 1 r1809G164 r1809G165
private theorem r1809S2656N32 : Budget r1809Packed 1809 r1809Den 2656 32 2 := @join r1809Packed 1809 r1809Den 2656 16 16 1 1 r1809G166 r1809G167
private theorem r1809S2688N20 : Budget r1809Packed 1809 r1809Den 2688 20 1 := @join r1809Packed 1809 r1809Den 2688 16 4 1 0 r1809G168 r1809G169
private theorem r1809S2304N64 : Budget r1809Packed 1809 r1809Den 2304 64 4 := @join r1809Packed 1809 r1809Den 2304 32 32 2 2 r1809S2304N32 r1809S2336N32
private theorem r1809S2368N64 : Budget r1809Packed 1809 r1809Den 2368 64 4 := @join r1809Packed 1809 r1809Den 2368 32 32 2 2 r1809S2368N32 r1809S2400N32
private theorem r1809S2432N64 : Budget r1809Packed 1809 r1809Den 2432 64 4 := @join r1809Packed 1809 r1809Den 2432 32 32 2 2 r1809S2432N32 r1809S2464N32
private theorem r1809S2496N64 : Budget r1809Packed 1809 r1809Den 2496 64 4 := @join r1809Packed 1809 r1809Den 2496 32 32 2 2 r1809S2496N32 r1809S2528N32
private theorem r1809S2560N64 : Budget r1809Packed 1809 r1809Den 2560 64 4 := @join r1809Packed 1809 r1809Den 2560 32 32 2 2 r1809S2560N32 r1809S2592N32
private theorem r1809S2624N64 : Budget r1809Packed 1809 r1809Den 2624 64 4 := @join r1809Packed 1809 r1809Den 2624 32 32 2 2 r1809S2624N32 r1809S2656N32
private theorem r1809S2304N128 : Budget r1809Packed 1809 r1809Den 2304 128 8 := @join r1809Packed 1809 r1809Den 2304 64 64 4 4 r1809S2304N64 r1809S2368N64
private theorem r1809S2432N128 : Budget r1809Packed 1809 r1809Den 2432 128 8 := @join r1809Packed 1809 r1809Den 2432 64 64 4 4 r1809S2432N64 r1809S2496N64
private theorem r1809S2560N128 : Budget r1809Packed 1809 r1809Den 2560 128 8 := @join r1809Packed 1809 r1809Den 2560 64 64 4 4 r1809S2560N64 r1809S2624N64
private theorem r1809S2304N256 : Budget r1809Packed 1809 r1809Den 2304 256 16 := @join r1809Packed 1809 r1809Den 2304 128 128 8 8 r1809S2304N128 r1809S2432N128
private theorem r1809S2560N148 : Budget r1809Packed 1809 r1809Den 2560 148 9 := @join r1809Packed 1809 r1809Den 2560 128 20 8 1 r1809S2560N128 r1809S2688N20
private theorem r1809S2304N404 : Budget r1809Packed 1809 r1809Den 2304 404 25 := @join r1809Packed 1809 r1809Den 2304 256 148 16 9 r1809S2304N256 r1809S2560N148
theorem r1809Part3 : Budget r1809Packed 1809 r1809Den 2304 404 25 := r1809S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
